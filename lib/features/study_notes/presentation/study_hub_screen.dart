import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/sync_status_chip.dart';
import '../../flashcards/presentation/decks_tab.dart';
import '../../flashcards/presentation/quizzes_tab.dart';
import 'notes_tab.dart';

class StudyHubScreen extends StatelessWidget {
  const StudyHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Study'),
          actions: [
            const SyncStatusChip(),
            IconButton(
              tooltip: 'Settings',
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push('/settings'),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Notes'),
              Tab(text: 'Flashcards'),
              Tab(text: 'Quizzes'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            NotesTab(),
            DecksTab(),
            QuizzesTab(),
          ],
        ),
      ),
    );
  }
}
