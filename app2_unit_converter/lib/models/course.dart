class Course {
  final String title;
  final double creditUnits;
  final String grade;

  const Course({
    required this.title,
    required this.creditUnits,
    required this.grade,
  });

  double get gradePoint => switch (grade) {
    'A' => 5,
    'B' => 4,
    'C' => 3,
    'D' => 2,
    'E' => 1,
    _ => 0,
  };
}
