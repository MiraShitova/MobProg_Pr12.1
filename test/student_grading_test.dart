import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pr12_1/student.dart';
import 'package:pr12_1/grade_calculator.dart';
import 'package:pr12_1/student_repository.dart';
import 'package:pr12_1/course_manager.dart';

class MockStudentRepository extends Mock implements StudentRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(Student(id: '', name: ''));
  });

  group('1. Модель Student Tests', () {
    test('1.1. fromJson повинен створювати об\'єкт з Map (AAA)', () {
      final json = {'id': 's1', 'name': 'Ivan', 'grades': {'math': 90.0}};

      final student = Student.fromJson(json);

      expect(student.id, 's1');
      expect(student.name, 'Ivan');
      expect(student.grades['math'], 90.0);
    });

    test('1.2. toJson повинен повертати коректну Map (AAA)', () {
      final student = Student(id: 's1', name: 'Ivan', grades: {'math': 80.0});

      final result = student.toJson();

      expect(result['id'], 's1');
      expect(result['grades']['math'], 80.0);
    });

    test('1.3. copyWith повинен оновлювати поля (AAA)', () {
      final student = Student(id: 's1', name: 'Ivan');

      final updated = student.copyWith(name: 'Petro');

      expect(updated.name, 'Petro');
      expect(updated.id, 's1');
    });

    test('1.4. averageGrade рахує середнє (AAA)', () {
      final student = Student(id: '1', name: 'A', grades: {'m': 100, 's': 50});

      final avg = student.averageGrade;

      expect(avg, 75.0);
    });

    test('1.5. averageGrade повертає 0 для порожніх оцінок (AAA)', () {
      final student = Student(id: '1', name: 'A', grades: {});

      final avg = student.averageGrade;

      expect(avg, 0.0);
    });
  });

  group('2. Клас GradeCalculator Tests', () {
    final calc = GradeCalculator();

    test('2.1. calculateAverage (AAA)', () {
      final grades = [10.0, 30.0];
      final res = calc.calculateAverage(grades);
      expect(res, 20.0);
    });

    test('2.2. calculateGPA (Техвимоги: 90→4.0, 75→3.0, 60→2.0)', () {
      expect(calc.calculateGPA([90]), 4.0);
      expect(calc.calculateGPA([75]), 3.0);
      expect(calc.calculateGPA([60]), 2.0);
    });

    test('2.3. getLetterGrade за відсотком (AAA)', () {
      expect(calc.getLetterGrade(92), 'A');
      expect(calc.getLetterGrade(50), 'F');
    });

    test('2.4. isPassingGrade (>= 60%) (AAA)', () {
      expect(calc.isPassingGrade(60), true);
      expect(calc.isPassingGrade(59), false);
    });

    test('2.5. Граничний випадок: Всі оцінки 0', () {
      expect(calc.calculateAverage([0, 0]), 0.0);
      expect(calc.calculateGPA([0]), 0.0);
    });

    test('2.6. Граничний випадок: Оцінки > 100', () {
      expect(calc.calculateAverage([120, 140]), 130.0);
      expect(calc.calculateGPA([110]), 4.0);
    });

    test('2.7. GPA для порожнього списку (Техвимога)', () {
      final res = calc.calculateGPA([]);
      expect(res, 0.0);
    });
  });

  group('3. Клас CourseManager Tests (Mocking)', () {
    late CourseManager manager;
    late MockStudentRepository repo;

    setUp(() {
      repo = MockStudentRepository();
      manager = CourseManager(repo);
    });

    test('3.1. addGrade додає оцінку (AAA)', () async {
      final s = Student(id: '1', name: 'I', grades: {});
      when(() => repo.getStudent('1')).thenAnswer((_) async => s);
      when(() => repo.saveStudent(any())).thenAnswer((_) async => {});

      await manager.addGrade('1', 'm', 90);

      verify(() => repo.saveStudent(any())).called(1);
    });

    test('3.2. getStudentReport повертає звіт (AAA)', () async {
      final s = Student(id: '1', name: 'Ivan', grades: {'m': 80});
      when(() => repo.getStudent('1')).thenAnswer((_) async => s);

      final report = await manager.getStudentReport('1');

      expect(report!['name'], 'Ivan');
    });

    test('3.3. getStudentReport повертає null для відсутнього (AAA)', () async {
      when(() => repo.getStudent('X')).thenAnswer((_) async => null);
      final res = await manager.getStudentReport('X');
      expect(res, isNull);
    });

    test('3.4. getTopStudents сортує за середнім балом (AAA)', () async {
      final s1 = Student(id: '1', name: 'Low', grades: {'m': 50});
      final s2 = Student(id: '2', name: 'High', grades: {'m': 100});
      when(() => repo.getAllStudents()).thenAnswer((_) async => [s1, s2]);

      final top = await manager.getTopStudents(1);

      expect(top.first.name, 'High');
    });

    test('3.5. getTopStudents повертає порожній список для 0 студентів', () async {
      when(() => repo.getAllStudents()).thenAnswer((_) async => []);
      final top = await manager.getTopStudents(5);
      expect(top, isEmpty);
    });

    test('3.6. addGrade не викликає save для відсутнього студента', () async {
      when(() => repo.getStudent('0')).thenAnswer((_) async => null);
      await manager.addGrade('0', 'm', 10);
      verifyNever(() => repo.saveStudent(any()));
    });
  });
}
