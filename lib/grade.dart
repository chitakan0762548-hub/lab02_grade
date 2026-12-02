String gradeFor(double score) {
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  return 'F';
}

/// One student's result. The fields and the constructor are given.
class Student {
  const Student({required this.name, required this.score, this.nickname});

  final String name;
  final double score;

  /// Optional: may be null.
  final String? nickname;

  // TODO(Step 2): return the nickname, or the name when nickname is null.
  // One expression with ?? (no if needed).
  String get displayName => nickname ?? name;

  // TODO(Step 2): return gradeFor(score).
  String get grade => gradeFor(score);
}

// TODO(Step 2): return the mean score of [students]; 0 for an empty list.
// Use a for-in loop to add up s.score, then divide by students.length.
// Then delete the `skip:` of the Student group in test/grade_test.dart.
double average(List<Student> students) {
  if (students.isEmpty) return 0;
  double total = 0;
  for (final s in students) {
    total += s.score;
  }
  return total / students.length;
}