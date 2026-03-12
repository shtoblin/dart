void main() {
  List<String> students = [
    'Милана Филимонова',
    'Глеб Куприянов',
    'Дмитрий Солдатов',
    'Елисей Артемьев',
    'Павел Сол',
    'Володя Солодков'
  ];

  List<String> subjects = [
    'Математика',
    'Физика',
    'Химия',
    'Информатика'
  ];

  List<List<int>> grades = [
    [5, 4, 5, 5],
    [3, 4, 4, 3],
    [5, 5, 5, 5],
    [4, 4, 4, 4],
    [2, 3, 3, 4],
    [5, 5, 4, 5],
  ];

  print('СВОДНАЯ ТАБЛИЦА УСПЕВАЕМОСТИ');
  print('Студент'.padRight(20) + subjects.map((s) => s.padLeft(8)).join() + '  Ср.студента');

  List<double> studentAverages = [];
  for (int i = 0; i < students.length; i++) {
    String student = students[i].padRight(20);
    StringBuffer line = StringBuffer(student);
    
    // Вычисляем сумму оценок студента
    double sum = 0;
    for (int j = 0; j < subjects.length; j++) {
      int grade = grades[i][j];
      line.write(grade.toString().padLeft(8));
      sum += grade;
    }
    double avg = sum / subjects.length;
    studentAverages.add(avg);
    line.write(avg.toStringAsFixed(2).padLeft(10));
    print(line);
  }

  List<double> subjectAverages = [];
  for (int j = 0; j < subjects.length; j++) {
    double sum = 0;
    for (int i = 0; i < students.length; i++) {
      sum += grades[i][j];
    }
    subjectAverages.add(sum / students.length);
  }

  StringBuffer footer = StringBuffer('Ср. по предмету'.padRight(20));
  for (int j = 0; j < subjects.length; j++) {
    footer.write(subjectAverages[j].toStringAsFixed(2).padLeft(8));
  }
  double overallAverage = subjectAverages.reduce((a, b) => a + b) / subjects.length;
  footer.write(overallAverage.toStringAsFixed(2).padLeft(10));
  print(footer);
  print('');

  String searchName = 'Милана Филимонова';
  print('ПОИСК СТУДЕНТА: $searchName');
  int? studentIndex = students.indexWhere((s) => s == searchName);
  if (studentIndex != -1) {
    print('Оценки:');
    for (int j = 0; j < subjects.length; j++) {
      print('  ${subjects[j]}: ${grades[studentIndex][j]}');
    }
    double avg = studentAverages[studentIndex];
    String category;
    if (avg >= 4.5) {
      category = 'отличник';
    } else if (avg >= 3.5) {
      category = 'хорошист';
    } else {
      category = 'остальные';
    }
    print('Средний балл: ${avg.toStringAsFixed(2)}');
    print('Категория: $category');
  } else {
    print('Студент не найден');
  }
  print('');

  print('УНИКАЛЬНЫЕ ОЦЕНКИ');
  Set<int> uniqueGrades = {};
  for (var row in grades) {
    uniqueGrades.addAll(row);
  }
  print(uniqueGrades.toList()..sort());
  print('');

  print('МАКСИМАЛЬНЫЕ И МИНИМАЛЬНЫЕ ОЦЕНКИ ПО ПРЕДМЕТАМ');
  for (int j = 0; j < subjects.length; j++) {
    String subject = subjects[j];
    int maxGrade = -1;
    int minGrade = 6;
    List<String> maxStudents = [];
    List<String> minStudents = [];

    for (int i = 0; i < students.length; i++) {
      int grade = grades[i][j];
      if (grade > maxGrade) {
        maxGrade = grade;
        maxStudents = [students[i]];
      } else if (grade == maxGrade) {
        maxStudents.add(students[i]);
      }

      if (grade < minGrade) {
        minGrade = grade;
        minStudents = [students[i]];
      } else if (grade == minGrade) {
        minStudents.add(students[i]);
      }
    }

    print('$subject:');
    print('  Максимальная $maxGrade у: ${maxStudents.join(', ')}');
    print('  Минимальная $minGrade у: ${minStudents.join(', ')}');
  }
  print('');

  print('=== СТУДЕНТЫ С РОВНО ОДНОЙ ДВОЙКОЙ ===');
  bool foundOneDouble = false;
  for (int i = 0; i < students.length; i++) {
    int count2 = 0;
    int subjectIndex = -1;
    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] == 2) {
        count2++;
        subjectIndex = j;
      }
    }
    if (count2 == 1) {
      print('${students[i]} — предмет: ${subjects[subjectIndex]}');
      foundOneDouble = true;
    }
  }
  if (!foundOneDouble) {
    print('Нет таких студентов');
  }
  print('');

  print('ПРЕДМЕТЫ СО СРЕДНИМ БАЛЛОМ ВЫШЕ ОБЩЕГО ($overallAverage)');
  for (int j = 0; j < subjects.length; j++) {
    if (subjectAverages[j] > overallAverage) {
      print('${subjects[j]} (${subjectAverages[j].toStringAsFixed(2)})');
    }
  }
  print('');

  print('КАТЕГОРИИ УСПЕВАЕМОСТИ');
  int excellent = 0;
  int good = 0;
  int other = 0;
  for (double avg in studentAverages) {
    if (avg >= 4.5) {
      excellent++;
    } else if (avg >= 3.5) {
      good++;
    } else {
      other++;
    }
  }
  print('Отличники (ср. >= 4.5): $excellent');
  print('Хорошисты (3.5 <= ср. < 4.5): $good');
  print('Остальные (ср. < 3.5): $other');
}