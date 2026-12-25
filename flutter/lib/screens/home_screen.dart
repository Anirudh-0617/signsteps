import 'package:flutter/material.dart';

import '../data/letters.dart';
import 'flashcards_screen.dart';
import 'quiz_screen.dart';

/// Shared in-memory progress: letters the learner has answered correctly.
class Progress {
  static final Set<String> mastered = <String>{};
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final done = Progress.mastered.length;
    final total = kLetters.length;
    return Scaffold(
      appBar: AppBar(title: const Text('SignSteps')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    SizedBox(
                      width: 72,
                      height: 72,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: total == 0 ? 0 : done / total,
                            strokeWidth: 8,
                          ),
                          Center(child: Text('$done/$total')),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'ASL alphabet, sign-first.\nVisual cues only — no audio needed.',
                        style: TextStyle(fontSize: 16, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.style),
              label: const Text('Flashcards'),
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const FlashcardsScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.quiz),
              label: const Text('Quiz mode'),
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const QuizScreen()),
                );
                setState(() {});
              },
            ),
            const Spacer(),
            const Text(
              'Built for Deaf and hard-of-hearing learners.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
