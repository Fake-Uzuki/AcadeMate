import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../data/flashcards_repository.dart';
import '../domain/quiz_grader.dart';
import 'flashcards_providers.dart';

class QuizRunnerScreen extends ConsumerStatefulWidget {
  const QuizRunnerScreen({
    super.key,
    required this.quiz,
    this.filterQuestionIds,
  });

  final LocalQuizze quiz;
  final List<String>? filterQuestionIds;

  @override
  ConsumerState<QuizRunnerScreen> createState() => _QuizRunnerScreenState();
}

class _QuizRunnerScreenState extends ConsumerState<QuizRunnerScreen> {
  List<LocalQuizQuestion>? _questions;
  final List<QuizAnswerSubmission> _submissions = [];
  final _shortAnswerController = TextEditingController();
  final _startedAt = DateTime.now().toUtc();

  int _index = 0;
  bool _answered = false;
  bool _lastCorrect = false;
  int? _selectedOption;
  String? _savedAttemptId;
  List<String> _missedIds = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final repo = ref.read(flashcardsRepositoryProvider);
      if (repo == null) return;
      final all = await repo.watchQuestions(widget.quiz.id).first;
      final filtered = widget.filterQuestionIds == null
          ? all
          : all.where((q) => widget.filterQuestionIds!.contains(q.id)).toList();
      if (mounted) setState(() => _questions = filtered);
    });
  }

  @override
  void dispose() {
    _shortAnswerController.dispose();
    super.dispose();
  }

  void _checkAnswer(LocalQuizQuestion q, {bool overrideCorrect = false}) {
    final correct = gradeQuestion(
      q,
      selectedOptionIndex: _selectedOption,
      answerText: _shortAnswerController.text,
      manualOverrideCorrect: overrideCorrect,
    );
    setState(() {
      _answered = true;
      _lastCorrect = correct;
    });
  }

  Future<void> _next(LocalQuizQuestion q) async {
    _submissions.add(
      QuizAnswerSubmission(
        questionId: q.id,
        selectedOptionIndex: _selectedOption,
        answerText: q.questionType == 'short_answer'
            ? _shortAnswerController.text.trim()
            : null,
        isCorrect: _lastCorrect,
      ),
    );
    _shortAnswerController.clear();

    final questions = _questions!;
    if (_index + 1 >= questions.length) {
      final repo = ref.read(flashcardsRepositoryProvider);
      if (repo != null) {
        final attemptId = await repo.recordQuizAttempt(
          quizId: widget.quiz.id,
          answers: _submissions,
          startedAtUtc: _startedAt,
        );
        final missed = await repo.getMissedQuestionIds(attemptId);
        if (mounted) {
          setState(() {
            _index++;
            _savedAttemptId = attemptId;
            _missedIds = missed;
          });
        }
        return;
      }
    }

    setState(() {
      _index++;
      _answered = false;
      _lastCorrect = false;
      _selectedOption = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = _questions;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: questions == null
          ? const Center(child: CircularProgressIndicator())
          : questions.isEmpty
              ? const Center(child: Text('No questions in this quiz yet.'))
              : _index >= questions.length
                  ? _buildSummary(context, theme)
                  : _buildQuestion(context, theme, questions[_index], questions.length),
    );
  }

  Widget _buildSummary(BuildContext context, ThemeData theme) {
    final correct = _submissions.where((s) => s.isCorrect).length;
    final total = _submissions.length;
    final pct = total == 0 ? 0 : (correct * 100 / total).round();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              pct >= 70 ? Icons.emoji_events_rounded : Icons.school_outlined,
              size: 64,
              color: pct >= 70 ? Colors.amber.shade700 : theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text('$pct%', style: theme.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text('$correct / $total correct'),
            if (_savedAttemptId != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Attempt saved to history.',
                  style: theme.textTheme.labelSmall,
                ),
              ),
            const SizedBox(height: 20),
            if (_missedIds.isNotEmpty) ...[
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => QuizRunnerScreen(
                      quiz: widget.quiz,
                      filterQuestionIds: _missedIds,
                    ),
                  ),
                ),
                icon: const Icon(Icons.replay),
                label: Text('Retry ${_missedIds.length} Missed Question(s)'),
              ),
              const SizedBox(height: 10),
            ],
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Quizzes'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(
    BuildContext context,
    ThemeData theme,
    LocalQuizQuestion q,
    int total,
  ) {
    final options = parseStringListJson(q.optionsJson);
    final accepted = parseStringListJson(q.acceptedAnswersJson);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        LinearProgressIndicator(value: (_index + 1) / total),
        const SizedBox(height: 8),
        Text(
          'Question ${_index + 1} of $total · ${q.questionType.replaceAll('_', ' ').toUpperCase()}',
          style: theme.textTheme.labelSmall,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(q.prompt, style: theme.textTheme.titleMedium),
          ),
        ),
        const SizedBox(height: 16),
        if (q.questionType == 'short_answer') ...[
          TextField(
            controller: _shortAnswerController,
            enabled: !_answered,
            decoration: const InputDecoration(
              labelText: 'Your Answer',
            ),
          ),
          if (_answered && !_lastCorrect) ...[
            const SizedBox(height: 8),
            Text(
              'Accepted: ${accepted.join(', ')}',
              style: TextStyle(color: theme.colorScheme.error),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _lastCorrect = true),
              icon: const Icon(Icons.check, size: 18),
              label: const Text('I got this right (override)'),
            ),
          ],
        ] else
          ...List.generate(options.length, (idx) {
            final isSelected = _selectedOption == idx;
            final isCorrectOpt = q.correctOptionIndex == idx;
            Color? bg;
            if (_answered) {
              if (isCorrectOpt) {
                bg = Colors.green.withValues(alpha: 0.2);
              } else if (isSelected && !isCorrectOpt) {
                bg = Colors.red.withValues(alpha: 0.2);
              }
            }
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              color: bg ??
                  (isSelected ? theme.colorScheme.primaryContainer : null),
              child: ListTile(
                title: Text(options[idx]),
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                ),
                onTap: _answered
                    ? null
                    : () => setState(() => _selectedOption = idx),
              ),
            );
          }),
        if (_answered && q.explanation != null && q.explanation!.isNotEmpty) ...[
          const SizedBox(height: 12),
          Card(
            color: theme.colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text('Explanation: ${q.explanation!}'),
            ),
          ),
        ],
        const SizedBox(height: 20),
        if (!_answered)
          FilledButton(
            onPressed: (q.questionType == 'short_answer' || _selectedOption != null)
                ? () => _checkAnswer(q)
                : null,
            child: const Text('Check Answer'),
          )
        else
          FilledButton(
            onPressed: () => _next(q),
            child: Text(_index + 1 >= total ? 'Finish Quiz' : 'Next Question'),
          ),
      ],
    );
  }
}
