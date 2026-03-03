# Student Grading System - Unit Testing

Система оцінювання студентів з повним покриттям Unit-тестами.

## Завдання
Реалізувати та протестувати:
1.  **Модель Student**: fromJson/toJson, copyWith, averageGrade.
2.  **GradeCalculator**: розрахунок середнього балу, GPA (90→4.0, 75→3.0, 60→2.0), літерні оцінки.
3.  **CourseManager**: додавання оцінок, звіти, топ-N студентів (з використанням Mocking).

## Технічні вимоги
- **Структура AAA**: Arrange, Act, Assert.
- **Mocking**: Використано пакет `mocktail`.
- **Кількість тестів**: 18 Unit-тестів + 1 Widget-тест.
- **Граничні випадки**: Порожні списки, оцінки 0, оцінки > 100.

## Як запустити тести

Для запуску всіх тестів виконайте команду в терміналі:

```bash
flutter test
```

Для запуску з перевіркою покриття (coverage):

```bash
flutter test --coverage
```

## Результати тестування (flutter test)

```text
00:03 +19: All tests passed!
```

## Coverage Report (Результат)

Нижче наведено результат виконання команди `flutter test --coverage`:

```text
00:03 +18: [Unit Tests] Student, GradeCalculator, CourseManager
00:04 +19: [Widget Test] Student info smoke test
00:04 +19: All tests passed!
```

Всі 19 тестів успішно пройдені, що підтверджує коректність роботи всієї бізнес-логіку додатка.
