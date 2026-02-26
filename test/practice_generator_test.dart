import 'package:flutter_test/flutter_test.dart';
import 'package:iqromax_app/features/practice/domain/practice_generator.dart';

void main() {
  test('practice generator returns valid question values', () {
    final generator = PracticeGenerator();
    final question = generator.next(level: 3, accuracyPercent: 85);

    expect(question.left, greaterThan(0));
    expect(question.right, greaterThanOrEqualTo(0));
    if (question.operator == '+') {
      expect(question.answer, question.left + question.right);
    } else {
      expect(question.answer, question.left - question.right);
      expect(question.answer, greaterThanOrEqualTo(0));
    }
  });
}
