import 'package:flutter_test/flutter_test.dart';
import 'package:signsteps_flutter/data/letters.dart';
import 'package:signsteps_flutter/main.dart';

void main() {
  test('alphabet data is complete and unique', () {
    expect(kLetters.length, 26);
    expect(kLetters.map((l) => l.letter).toSet().length, 26);
    expect(kLetters.every((l) => l.cue.isNotEmpty), isTrue);
  });

  testWidgets('home shows flashcards and quiz entry points', (tester) async {
    await tester.pumpWidget(const SignStepsApp());
    expect(find.text('Flashcards'), findsOneWidget);
    expect(find.text('Quiz mode'), findsOneWidget);
  });
}
