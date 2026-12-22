import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flashcards_providers.dart';
import 'quiz_runner_screen.dart';

class QuizzesTab extends ConsumerWidget {
  const QuizzesTab({super.key});

  Future<void> _createQuiz(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Quiz'),
        content: TextField(
          controller: titleController,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Quiz Title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    final title = titleController.text;
    titleController.dispose();
    if (saved != true || title.trim().isEmpty) return;

    final quizId =
        await ref.read(flashcardsRepositoryProvider)?.saveQuiz(title: title);
    if (quizId != null && context.mounted) {
      await _addQuestionDialog(context, ref, quizId);
    }
  }

  Future<void> _addQuestionDialog(
    BuildContext context,
    WidgetRef ref,
    String quizId,
  ) async {
    final promptController = TextEditingController();
    final optControllers = List.generate(4, (_) => TextEditingController());
    final shortController = TextEditingController();
    final expController = TextEditingController();
    var qType = 'mcq';
    var correctIndex = 0;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Add Question'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'mcq', label: Text('MCQ')),
                    ButtonSegment(value: 'true_false', label: Text('T/F')),
                    ButtonSegment(value: 'short_answer', label: Text('Short')),
                  ],
                  selected: {qType},
                  onSelectionChanged: (s) => setState(() {
                    qType = s.first;
                    correctIndex = 0;
                  }),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: promptController,
                  decoration: const InputDecoration(labelText: 'Question Prompt'),
                ),
                const SizedBox(height: 10),
                if (qType == 'mcq')
                  ...List.generate(
                    4,
                    (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              correctIndex == i
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: correctIndex == i ? Colors.green : null,
                            ),
                            onPressed: () => setState(() => correctIndex = i),
                          ),
                          Expanded(
                            child: TextField(
                              controller: optControllers[i],
                              decoration: InputDecoration(
                                labelText: 'Option ${i + 1}',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (qType == 'true_false')
                  DropdownButtonFormField<int>(
                    initialValue: correctIndex,
                    decoration:
                        const InputDecoration(labelText: 'Correct Answer'),
                    items: const [
                      DropdownMenuItem(value: 0, child: Text('True')),
                      DropdownMenuItem(value: 1, child: Text('False')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => correctIndex = v);
                    },
                  )
                else
                  TextField(
                    controller: shortController,
                    decoration: const InputDecoration(
                      labelText: 'Accepted Answers (comma-separated)',
                    ),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: expController,
                  decoration:
                      const InputDecoration(labelText: 'Explanation (optional)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save Question'),
            ),
          ],
        ),
      ),
    );

    final prompt = promptController.text;
    final opts = optControllers.map((c) => c.text.trim()).toList();
    final shortAns = shortController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final explanation = expController.text;

    promptController.dispose();
    for (final c in optControllers) {
      c.dispose();
    }
    shortController.dispose();
    expController.dispose();

    if (saved != true || prompt.trim().isEmpty) return;

    try {
      await ref.read(flashcardsRepositoryProvider)?.saveQuestion(
            quizId: quizId,
            questionType: qType,
            prompt: prompt,
            options: qType == 'mcq'
                ? opts
                : (qType == 'true_false' ? const ['True', 'False'] : null),
            correctOptionIndex: qType == 'short_answer' ? null : correctIndex,
            acceptedAnswers: qType == 'short_answer' ? shortAns : null,
            explanation: explanation,
          );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizzes = ref.watch(quizzesProvider).asData?.value ?? const [];
    final attempts =
        ref.watch(allQuizAttemptsProvider).asData?.value ?? const [];

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createQuiz(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Quiz'),
      ),
      body: quizzes.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No quizzes yet. Create one manually or generate from AI Notes!',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: quizzes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final quiz = quizzes[i];
                final qAttempts =
                    attempts.where((a) => a.quizId == quiz.id).toList();
                final lastScore = qAttempts.isEmpty
                    ? 'Not attempted'
                    : 'Last: ${qAttempts.first.scorePercent.round()}% (${qAttempts.length} attempt${qAttempts.length == 1 ? '' : 's'})';

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.quiz_outlined),
                    title: Text(quiz.title),
                    subtitle: Text('${quiz.source.toUpperCase()} · $lastScore'),
                    trailing: PopupMenuButton<String>(
                      onSelected: (action) async {
                        if (action == 'add_q') {
                          await _addQuestionDialog(context, ref, quiz.id);
                        } else if (action == 'delete') {
                          await ref
                              .read(flashcardsRepositoryProvider)
                              ?.softDeleteQuiz(quiz.id);
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'add_q',
                          child: Text('Add Question'),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete Quiz'),
                        ),
                      ],
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => QuizRunnerScreen(quiz: quiz),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
