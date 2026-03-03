import 'package:flutter/material.dart';
import 'student.dart';
import 'grade_calculator.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const StudentInfoPage(),
    );
  }
}

class StudentInfoPage extends StatelessWidget {
  const StudentInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = GradeCalculator();
    final student = Student(
      id: '1',
      name: 'Олександр Іванов',
      grades: {'Математика': 95, 'Фізика': 82, 'Історія': 75},
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Система оцінювання')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Студент: ${student.name}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text('Середній бал: ${student.averageGrade.toStringAsFixed(1)}'),
            Text('GPA: ${calc.calculateGPA(student.grades.values.toList()).toStringAsFixed(1)}'),
            const Divider(),
            const Text('Оцінки:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...student.grades.entries.map((e) => Text('${e.key}: ${e.value} (${calc.getLetterGrade(e.value)})')),
          ],
        ),
      ),
    );
  }
}
