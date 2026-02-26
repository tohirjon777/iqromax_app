import 'dart:math';

import 'practice_question.dart';

class PracticeGenerator {
  PracticeGenerator({Random? random}) : _random = random ?? Random();

  final Random _random;

  PracticeQuestion next({required int level, required int accuracyPercent}) {
    final maxValue = (10 + level * 3 + (accuracyPercent / 10).floor()).clamp(10, 250);
    final left = _random.nextInt(maxValue) + 1;
    final right = _random.nextInt(maxValue) + 1;
    final useSubtraction = _random.nextBool();

    if (useSubtraction) {
      final a = max(left, right);
      final b = min(left, right);
      return PracticeQuestion(left: a, right: b, answer: a - b, operator: '-');
    }

    return PracticeQuestion(
      left: left,
      right: right,
      answer: left + right,
      operator: '+',
    );
  }
}
