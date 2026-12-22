enum AiGenerationStage {
  idle,
  uploading,
  extracting,
  generating,
  previewReady,
  saving,
  saved,
  error,
}

class AiGenerationException implements Exception {
  const AiGenerationException(
    this.code,
    this.message, {
    this.retryable = false,
  });

  final String code;
  final String message;
  final bool retryable;

  @override
  String toString() => message;
}

class AiKeyConcept {
  const AiKeyConcept({required this.term, required this.definition});
  final String term;
  final String definition;

  Map<String, dynamic> toJson() => {'term': term, 'definition': definition};
}

class AiSummaryDraft {
  AiSummaryDraft({
    required this.title,
    required this.detectedLanguage,
    required this.summaryMarkdown,
    required this.keyConcepts,
    required this.takeaways,
    required this.lengthPreset,
    this.selected = true,
  });

  String title;
  String detectedLanguage;
  String summaryMarkdown;
  List<AiKeyConcept> keyConcepts;
  List<String> takeaways;
  String lengthPreset;
  bool selected;
}

class AiFlashcardDraft {
  AiFlashcardDraft({
    required this.front,
    required this.back,
    this.hint,
    this.selected = true,
  });

  String front;
  String back;
  String? hint;
  bool selected;
}

class AiQuizQuestionDraft {
  AiQuizQuestionDraft({
    required this.questionType, // mcq | true_false | short_answer
    required this.prompt,
    this.options,
    this.correctOptionIndex,
    this.acceptedAnswers,
    required this.explanation,
    this.selected = true,
  });

  String questionType;
  String prompt;
  List<String>? options;
  int? correctOptionIndex;
  List<String>? acceptedAnswers;
  String explanation;
  bool selected;
}

class AiStudyAidPreview {
  AiStudyAidPreview({
    required this.modelUsed,
    required this.promptTokens,
    required this.completionTokens,
    required this.estimatedCostUsd,
    required this.remainingRequests,
    this.extractedText,
    this.summary,
    this.suggestedDeckTitle,
    this.flashcards = const [],
    this.suggestedQuizTitle,
    this.questions = const [],
  });

  final String modelUsed;
  final int promptTokens;
  final int completionTokens;
  final double estimatedCostUsd;
  final int remainingRequests;
  final String? extractedText;
  final AiSummaryDraft? summary;
  String? suggestedDeckTitle;
  final List<AiFlashcardDraft> flashcards;
  String? suggestedQuizTitle;
  final List<AiQuizQuestionDraft> questions;

  /// Strictly validates structured AI preview JSON before letting the user view/save it.
  factory AiStudyAidPreview.fromValidatedJson(
    Map<String, dynamic> response, {
    String lengthPreset = 'medium',
  }) {
    final rawPreview = response['preview'];
    if (rawPreview is! Map<String, dynamic>) {
      throw const AiGenerationException(
        'AI_INVALID_OUTPUT',
        'AI response did not contain a valid preview object.',
        retryable: true,
      );
    }

    if (rawPreview['readable'] == false) {
      throw const AiGenerationException(
        'UNREADABLE_IMAGE',
        'The uploaded file was too blurry or unreadable to extract notes.',
        retryable: false,
      );
    }

    AiSummaryDraft? summary;
    if (rawPreview['summary'] != null) {
      final s = rawPreview['summary'];
      if (s is! Map<String, dynamic>) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'Summary object was malformed.',
          retryable: true,
        );
      }
      final title = (s['title'] as String?)?.trim() ?? '';
      final md = (s['summary_markdown'] as String?)?.trim() ?? '';
      if (title.isEmpty || md.length < 20) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'Generated summary was incomplete.',
          retryable: true,
        );
      }
      final rawConcepts = (s['key_concepts'] as List?) ?? const [];
      final concepts = rawConcepts
          .whereType<Map<String, dynamic>>()
          .map(
            (c) => AiKeyConcept(
              term: (c['term'] as String?)?.trim() ?? '',
              definition: (c['definition'] as String?)?.trim() ?? '',
            ),
          )
          .where((c) => c.term.isNotEmpty && c.definition.isNotEmpty)
          .toList();
      final takeaways = ((s['takeaways'] as List?) ?? const [])
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
      if (concepts.isEmpty || takeaways.isEmpty) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'Generated summary lacked key concepts or takeaways.',
          retryable: true,
        );
      }
      summary = AiSummaryDraft(
        title: title,
        detectedLanguage: (s['detected_language'] as String?) ?? 'auto',
        summaryMarkdown: md,
        keyConcepts: concepts,
        takeaways: takeaways,
        lengthPreset: lengthPreset,
      );
    }

    String? suggestedDeckTitle;
    final flashcards = <AiFlashcardDraft>[];
    if (rawPreview['flashcards'] != null) {
      final f = rawPreview['flashcards'];
      if (f is! Map<String, dynamic>) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'Flashcards object was malformed.',
          retryable: true,
        );
      }
      suggestedDeckTitle = (f['suggested_deck_title'] as String?)?.trim();
      final rawCards = (f['cards'] as List?) ?? const [];
      for (final c in rawCards) {
        if (c is! Map<String, dynamic>) continue;
        final front = (c['front'] as String?)?.trim() ?? '';
        final back = (c['back'] as String?)?.trim() ?? '';
        if (front.isEmpty || back.isEmpty) {
          throw const AiGenerationException(
            'AI_INVALID_OUTPUT',
            'One or more generated flashcards were empty.',
            retryable: true,
          );
        }
        flashcards.add(
          AiFlashcardDraft(
            front: front,
            back: back,
            hint: (c['hint'] as String?)?.trim(),
          ),
        );
      }
      if (flashcards.isEmpty) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'No valid flashcards were returned.',
          retryable: true,
        );
      }
    }

    String? suggestedQuizTitle;
    final questions = <AiQuizQuestionDraft>[];
    if (rawPreview['quiz'] != null) {
      final qz = rawPreview['quiz'];
      if (qz is! Map<String, dynamic>) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'Quiz object was malformed.',
          retryable: true,
        );
      }
      suggestedQuizTitle = (qz['suggested_quiz_title'] as String?)?.trim();
      final rawQuestions = (qz['questions'] as List?) ?? const [];
      for (final item in rawQuestions) {
        if (item is! Map<String, dynamic>) {
          throw const AiGenerationException(
            'AI_INVALID_OUTPUT',
            'Malformed quiz question.',
            retryable: true,
          );
        }
        final type = (item['question_type'] as String?) ?? '';
        final prompt = (item['prompt'] as String?)?.trim() ?? '';
        final explanation = (item['explanation'] as String?)?.trim() ?? '';
        if (prompt.isEmpty || explanation.isEmpty) {
          throw const AiGenerationException(
            'AI_INVALID_OUTPUT',
            'Quiz question lacked prompt or explanation.',
            retryable: true,
          );
        }
        if (type == 'mcq') {
          final opts = ((item['options'] as List?) ?? const [])
              .map((e) => e.toString().trim())
              .toList();
          final idx = (item['correct_option_index'] as num?)?.toInt();
          if (opts.length != 4 || opts.toSet().length != 4 || idx == null || idx < 0 || idx > 3) {
            throw const AiGenerationException(
              'AI_INVALID_OUTPUT',
              'MCQ question must contain 4 distinct options and index 0..3.',
              retryable: true,
            );
          }
          questions.add(
            AiQuizQuestionDraft(
              questionType: type,
              prompt: prompt,
              options: opts,
              correctOptionIndex: idx,
              explanation: explanation,
            ),
          );
        } else if (type == 'true_false') {
          final idx = (item['correct_option_index'] as num?)?.toInt();
          if (idx != 0 && idx != 1) {
            throw const AiGenerationException(
              'AI_INVALID_OUTPUT',
              'True/False question must specify index 0 or 1.',
              retryable: true,
            );
          }
          questions.add(
            AiQuizQuestionDraft(
              questionType: type,
              prompt: prompt,
              options: const ['True', 'False'],
              correctOptionIndex: idx,
              explanation: explanation,
            ),
          );
        } else if (type == 'short_answer') {
          final accepted = ((item['accepted_answers'] as List?) ?? const [])
              .map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList();
          if (accepted.isEmpty) {
            throw const AiGenerationException(
              'AI_INVALID_OUTPUT',
              'Short answer question lacked accepted answers.',
              retryable: true,
            );
          }
          questions.add(
            AiQuizQuestionDraft(
              questionType: type,
              prompt: prompt,
              acceptedAnswers: accepted,
              explanation: explanation,
            ),
          );
        } else {
          throw AiGenerationException(
            'AI_INVALID_OUTPUT',
            'Unsupported question type: $type',
            retryable: true,
          );
        }
      }
      if (questions.isEmpty) {
        throw const AiGenerationException(
          'AI_INVALID_OUTPUT',
          'No valid quiz questions were returned.',
          retryable: true,
        );
      }
    }

    return AiStudyAidPreview(
      modelUsed: (response['model_used'] as String?) ?? 'gemini-2.5-flash',
      promptTokens: (response['prompt_tokens'] as num?)?.toInt() ?? 0,
      completionTokens: (response['completion_tokens'] as num?)?.toInt() ?? 0,
      estimatedCostUsd: (response['estimated_cost_usd'] as num?)?.toDouble() ?? 0.0,
      remainingRequests: (response['remaining_requests'] as num?)?.toInt() ?? 0,
      extractedText: rawPreview['extracted_text'] as String?,
      summary: summary,
      suggestedDeckTitle: suggestedDeckTitle,
      flashcards: flashcards,
      suggestedQuizTitle: suggestedQuizTitle,
      questions: questions,
    );
  }
}
