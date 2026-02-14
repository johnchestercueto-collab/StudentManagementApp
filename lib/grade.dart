import 'student.dart';

class Grade {
  final Student student;
  final double score;

  Grade({required this.student, required this.score});

  String get letterGrade {
    if (score >= 90) return 'A';
    if (score >= 80) return 'B';
    if (score >= 70) return 'C';
    if (score >= 60) return 'D';
    return 'F';
  }
}