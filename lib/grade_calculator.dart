class GradeCalculator {
  // 2. Середня оцінка
  double calculateAverage(List<double> grades) {
    if (grades.isEmpty) return 0.0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }

  // 2. GPA за 4-бальною шкалою (90→4.0, 75→3.0, 60→2.0)
  double calculateGPA(List<double> grades) {
    if (grades.isEmpty) return 0.0;
    
    double totalPoints = 0.0;
    for (var grade in grades) {
      if (grade >= 90) {
        totalPoints += 4.0;
      } else if (grade >= 75) {
        totalPoints += 3.0;
      } else if (grade >= 60) {
        totalPoints += 2.0;
      } else {
        totalPoints += 0.0;
      }
    }
    return totalPoints / grades.length;
  }

  // 2. A, B, C, D, F за відсотком
  String getLetterGrade(double score) {
    if (score >= 90) return 'A';
    if (score >= 80) return 'B';
    if (score >= 70) return 'C';
    if (score >= 60) return 'D';
    return 'F';
  }

  // 2. Прохідна оцінка (>= 60%)
  bool isPassingGrade(double score) {
    return score >= 60.0;
  }
}
