import 'package:academate/features/study_notes/domain/ai_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AiStudyAidPreview strict validation', () {
    test('parses valid summary, flashcards, and quiz bundle', () {
      final preview = AiStudyAidPreview.fromValidatedJson({
        'model_used': 'gemini-2.5-flash',
        'prompt_tokens': 400,
        'completion_tokens': 300,
        'estimated_cost_usd': 0.00024,
        'remaining_requests': 19,
        'preview': {
          'readable': true,
          'extracted_text': 'Sample text',
          'summary': {
            'title': 'Cell Biology',
            'detected_language': 'en',
            'summary_markdown': 'Cells are the basic structural and functional units of life.',
            'key_concepts': [
              {'term': 'ATP', 'definition': 'Primary energy currency of cells.'},
            ],
            'takeaways': ['ATP powers cellular work.'],
          },
          'flashcards': {
            'suggested_deck_title': 'Cell Bio Deck',
            'cards': [
              {'front': 'What is ATP?', 'back': 'Adenosine triphosphate', 'hint': 'Energy'},
            ],
          },
          'quiz': {
            'suggested_quiz_title': 'Cell Bio Quiz',
            'questions': [
              {
                'question_type': 'mcq',
                'prompt': 'Which organelle makes ATP?',
                'options': ['Nucleus', 'Mitochondria', 'Ribosome', 'Golgi'],
                'correct_option_index': 1,
                'explanation': 'Mitochondria perform cellular respiration.',
              },
              {
                'question_type': 'true_false',
                'prompt': 'Ribosomes synthesize proteins.',
                'options': ['True', 'False'],
                'correct_option_index': 0,
                'explanation': 'Ribosomes translate mRNA into proteins.',
              },
              {
                'question_type': 'short_answer',
                'prompt': 'What is the cell energy molecule?',
                'accepted_answers': ['ATP', 'adenosine triphosphate'],
                'explanation': 'ATP stores chemical energy.',
              },
            ],
          },
        },
      });

      expect(preview.summary?.title, 'Cell Biology');
      expect(preview.flashcards.length, 1);
      expect(preview.questions.length, 3);
      expect(preview.remainingRequests, 19);
    });

    test('rejects unreadable image responses clearly', () {
      expect(
        () => AiStudyAidPreview.fromValidatedJson({
          'preview': {'readable': false},
        }),
        throwsA(
          isA<AiGenerationException>()
              .having((e) => e.code, 'code', 'UNREADABLE_IMAGE'),
        ),
      );
    });

    test('rejects invalid MCQ with duplicate options or bad index', () {
      expect(
        () => AiStudyAidPreview.fromValidatedJson({
          'preview': {
            'quiz': {
              'suggested_quiz_title': 'Bad Quiz',
              'questions': [
                {
                  'question_type': 'mcq',
                  'prompt': 'Test?',
                  'options': ['A', 'A', 'B', 'C'],
                  'correct_option_index': 0,
                  'explanation': 'Duplicate option should fail.',
                },
              ],
            },
          },
        }),
        throwsA(isA<AiGenerationException>()),
      );
    });
  });
}
