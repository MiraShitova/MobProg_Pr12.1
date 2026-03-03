import 'student.dart';

abstract class StudentRepository {
  Future<Student?> getStudent(String id);
  Future<void> saveStudent(Student student);
  Future<List<Student>> getAllStudents();
}
