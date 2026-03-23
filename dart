void main() {

  List<String> students = ["Вася", "Аретмий", "Евпатий", "Братан"];
  List<String> subjects = ["Математика", "Физика", "Информатика"];

  List<List<int>> grades = [
    [5, 4, 5],
    [3, 2, 4], 
    [4, 5, 5], 
    [2, 3, 3], 
  ];

  // 1.
  List<String> excellent = [];
  List<String> good = [];
  List<String> others = [];

  for (int i = 0; i < students.length; i++) {
    double sum = 0;

    for (int j = 0; j < grades[i].length; j++) {
      sum += grades[i][j];
    }

    double avg = sum / grades[i].length;

    if (avg >= 4.5) {
      excellent.add(students[i]);
    } else if (avg >= 3.5) {
      good.add(students[i]);
    } else {
      others.add(students[i]);
    }
  }

  print("Отличники: $excellent");
  print("Хорошисты: $good");
  print("Остальные: $others\n");

  // 2. 
  int count2 = 0, count3 = 0, count4 = 0, count5 = 0;

  for (var row in grades) {
    for (var g in row) {
      if (g == 2) count2++;
      if (g == 3) count3++;
      if (g == 4) count4++;
      if (g == 5) count5++;
    }
  }

  print("2: $count2");
  print("3: $count3");
  print("4: $count4");
  print("5: $count5\n");

  // 3. 
  print("Пятёрки по предметам:");
  for (int j = 0; j < subjects.length; j++) {
    List<String> top = [];

    for (int i = 0; i < students.length; i++) {
      if (grades[i][j] == 5) {
        top.add(students[i]);
      }
    }

    print("${subjects[j]}: $top");
  }
  print("");

  // 4.
  print("Без двоек:");
  for (int j = 0; j < subjects.length; j++) {
    bool hasTwo = false;

    for (int i = 0; i < students.length; i++) {
      if (grades[i][j] == 2) {
        hasTwo = true;
      }
    }

    if (!hasTwo) {
      print(subjects[j]);
    }
  }
  print("");

  // 5. 
  int maxTwos = 0;
  String worstSubject = "";

  for (int j = 0; j < subjects.length; j++) {
    int count = 0;

    for (int i = 0; i < students.length; i++) {
      if (grades[i][j] == 2) {
        count++;
      }
    }

    if (count > maxTwos) {
      maxTwos = count;
      worstSubject = subjects[j];
    }
  }

  print("Больше всего двоек: $worstSubject — $maxTwos\n");

  // 6.
  int maxFives = 0;

  List<int> fivesPerStudent = [];

  for (int i = 0; i < students.length; i++) {
    int count = 0;

    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] == 5) {
        count++;
      }
    }

    fivesPerStudent.add(count);

    if (count > maxFives) {
      maxFives = count;
    }
  }

  print("Больше всего пятёрок:");
  for (int i = 0; i < students.length; i++) {
    if (fivesPerStudent[i] == maxFives) {
      print("${students[i]} — $maxFives");
    }
  }
  print("");

  // 7
  print("Оценки ниже 4:");
  for (int i = 0; i < students.length; i++) {
    List<String> bad = [];

    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] < 4) {
        bad.add(subjects[j]);
      }
    }

    print("${students[i]}: ${bad.length} — $bad");
  }
  print("");

  // 8
  print("пары с 5");
  for (int i = 0; i < students.length; i++) {
    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] == 5) {
        print("${students[i]} — ${subjects[j]}");
      }
    }
  }
}
