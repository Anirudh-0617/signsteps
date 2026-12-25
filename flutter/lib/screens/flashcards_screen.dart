import 'package:flutter/material.dart';

import '../data/letters.dart';
import 'home_screen.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  final _controller = PageController();
  int _index = 0;
  bool _showCue = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flashcards ${_index + 1}/${kLetters.length}')),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: kLetters.length,
              onPageChanged: (i) => setState(() {
                _index = i;
                _showCue = false;
              }),
              itemBuilder: (context, i) {
                final item = kLetters[i];
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => setState(() => _showCue = !_showCue),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                item.letter,
                                style: const TextStyle(
                                  fontSize: 120,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _showCue ? item.cue : 'Tap to reveal the handshape cue',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 18, height: 1.4),
                              ),
                              if (_showCue) ...[
                                const SizedBox(height: 8),
                                Text(item.tip, textAlign: TextAlign.center),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _index == 0
                        ? null
                        : () => _controller.previousPage(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                            ),
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      Progress.mastered.add(kLetters[_index].letter);
                      if (_index < kLetters.length - 1) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                        );
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text('I know this'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
