import 'package:flutter/material.dart';
import 'student.dart';
import 'grade.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Grading System',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const GradeListPage(),
    );
  }
}

class GradeListPage extends StatelessWidget {
  const GradeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Example students and grades
    final students = [
      Student(id: '1', name: 'Alice'),
      Student(id: '2', name: 'Bob'),
      Student(id: '3', name: 'Charlie'),
    ];

    final grades = [
      Grade(student: students[0], score: 92),
      Grade(student: students[1], score: 76),
      Grade(student: students[2], score: 85),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Grades'),
      ),
      body: ListView.builder(
        itemCount: grades.length,
        itemBuilder: (context, index) {
          final grade = grades[index];
          return ListTile(
            title: Text(grade.student.name),
            subtitle: Text('Score: ${grade.score}'),
            trailing: Text(
              grade.letterGrade,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
                fontSize: 18,
              ),
            ),
          );
        },
      ),
    );
  }
}
