import 'dart:math';

import 'package:flutter/material.dart';

import '../data/letters.dart';
import 'home_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _random = Random();
  late SignLetter _answer;
  late List<SignLetter> _options;
  String? _picked;
  int _streak = 0;
  int _score = 0;
  int _round = 0;

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    final pool = List<SignLetter>.of(kLetters)..shuffle(_random);
    _answer = pool.first;
    _options = pool.take(4).toList()..shuffle(_random);
    _picked = null;
    _round++;
  }

  void _pick(SignLetter choice) {
    if (_picked != null) return;
    setState(() {
      _picked = choice.letter;
      if (choice.letter == _answer.letter) {
        _score++;
        _streak++;
        Progress.mastered.add(_answer.letter);
      } else {
        _streak = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz · score $_score · streak $_streak')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('Which letter is this handshape?'),
                    const SizedBox(height: 12),
                    Text(
                      _answer.cue,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ..._options.map((option) {
              final isAnswer = option.letter == _answer.letter;
              final isPicked = option.letter == _picked;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FilledButton.tonal(
                  style: _picked == null
                      ? null
                      : FilledButton.styleFrom(
                          backgroundColor: isAnswer
                              ? Colors.green.shade200
                              : isPicked
                                  ? Colors.red.shade200
                                  : null,
                        ),
                  onPressed: () => _pick(option),
                  child: Text(option.letter, style: const TextStyle(fontSize: 22)),
                ),
              );
            }),
            const Spacer(),
            if (_picked != null)
              FilledButton(
                onPressed: () => setState(_next),
                child: Text(_round >= 10 ? 'Keep going' : 'Next question'),
              ),
          ],
        ),
      ),
    );
  }
}
