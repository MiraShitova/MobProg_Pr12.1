class Student {
  final String id;
  final String name;
  final Map<String, double> grades;

  Student({required this.id, required this.name, this.grades = const {}});

  // 1. Поле averageGrade
  double get averageGrade {
    if (grades.isEmpty) return 0.0;
    return grades.values.reduce((a, b) => a + b) / grades.length;
  }

  // 1. fromJson
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      grades: Map<String, double>.from(json['grades'] ?? {}),
    );
  }

  // 1. toJson
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'grades': grades,
      };

  // 1. copyWith
  Student copyWith({String? id, String? name, Map<String, double>? grades}) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      grades: grades ?? this.grades,
    );
  }
}
