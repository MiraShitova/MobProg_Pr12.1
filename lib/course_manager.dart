import 'student.dart';
import 'student_repository.dart';

class CourseManager {
  final StudentRepository repository;

  CourseManager(this.repository);

  // 3. Додати оцінку
  Future<void> addGrade(String studentId, String courseId, double grade) async {
    final student = await repository.getStudent(studentId);
    if (student != null) {
      final updatedGrades = Map<String, double>.from(student.grades);
      updatedGrades[courseId] = grade;
      await repository.saveStudent(student.copyWith(grades: updatedGrades));
    }
  }

  // 3. Звіт по студенту
  Future<Map<String, dynamic>?> getStudentReport(String studentId) async {
    final student = await repository.getStudent(studentId);
    if (student == null) return null;

    return {
      'name': student.name,
      'averageGrade': student.averageGrade,
      'grades': student.grades,
    };
  }

  // 3. Топ-N студентів за середньою оцінкою
  Future<List<Student>> getTopStudents(int n) async {
    final students = await repository.getAllStudents();
    students.sort((a, b) => b.averageGrade.compareTo(a.averageGrade));
    return students.take(n).toList();
  }
}
