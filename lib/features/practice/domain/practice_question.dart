class PracticeQuestion {
  const PracticeQuestion({
    required this.left,
    required this.right,
    required this.answer,
    required this.operator,
  });

  final int left;
  final int right;
  final int answer;
  final String operator;

  String get expression => '$left $operator $right';
}
