// расширенный отчет по группе
import 'dart:convert';
import 'dart:io';
import 'dart:math';

void main() {
    List<String> students = 
    ["Соколова А.Ю",
    "Вениаминова М.А",
    "Головачев Н.А",
    "Барышников Н.С"];
    List<List<int>> grades = 
    [[4,5,5,2], 
    [4,5,5,4],
    [5,5,4,5],
    [4,3,2,4]];
    List<String> disciplines = 
    ["ОАиП",
    "ССиТД",
    "ОПБД",
    "ОСиС"];
    bool menu = true;
    while (menu) {
      print("Меню: ");
      print("1. Сводная таблица");
      print("2. Вывод статистики по фамилии");
      print("3. Список уникальных оценок");
      print("4. Макс. и мин. оценка по предмету");
      print("5. Двоечки");
      print("6. Дисциплины с высшим средним баллом"); // Средний балл выше общ. среднего балла по группе
      print("7. Подсчёт студентов по категориям"); // Отличники, хорошисты, остальные
      print("8. Выход");
      print("Ваш выбор: ");

      int choiceInMenu = int.parse(stdin.readLineSync()!);
      switch(choiceInMenu) {
        case 1:
          summary_table(students, grades, disciplines);
          break;
        case 2:
          find_by_surname(students, grades, disciplines);
          break;  
        case 3:
          unique_grades(students, grades);
          break;
        case 4:
          max_min_grade(students, grades, disciplines);
          break;
        case 5:
          dvoechka(students, grades, disciplines);
          break;
        case 6:
          average_bigger_than_groups(grades, disciplines);
          break;
        case 7:
          students_in_dif_category(students, grades);
          break;
        case 8:
        menu = false;           
      }
    }
}
double average_counter(grades, int studIndex) {
    if (grades[studIndex].isEmpty) return 0.0;
    int sum = 0;
    for (int grade in grades[studIndex]) {
      sum += grade;
    }
    return sum / grades[studIndex].length;
}
double average_by_discipline(List<List<int>> grades, int discipIndex) {
    int sum = 0;
    for (int i = 0; i < grades.length; i++) {
      sum += grades[i][discipIndex];
    }
    return sum / grades.length;
}
String which_category(double averg) {
  if (averg >= 4.5) {
    return "Отличник";
  }
  if (averg >= 3.5) {
    return "Хорошист";
  }
  return "Остальные";
}

void summary_table(students,grades,disciplines) {
      stdout.write("Студент: ");
      for(String discpl in disciplines) {
        stdout.write("\t$discpl");
      }
      print("\tСредний балл: ");
      for (int i = 0; i < students.length; i++) {
        stdout.write(students[i]);
        for (int grade in grades[i]) {
          stdout.write("\t$grade");
        }
        double avergStudent = average_counter(grades, i);
        print("\t${avergStudent}");
      }
      stdout.write("Ср. б. по пр.:");
      for (int k = 0; k < disciplines.length; k++) {
        double avergDiscipline = average_by_discipline(grades, k);
        stdout.write("\t${avergDiscipline}");
      }
      print("");
    }
void find_by_surname(students,grades,disciplines) {
  print("Введите фамилию для поиска: ");
  String entered_surname = stdin.readLineSync(encoding: utf8)!.trim();
  bool founded = false;

  for (int i = 0; i < students.length; i ++) {
    String fullName = students[i];
    String surname = fullName.split(' ')[0];
    if (surname.toLowerCase() == entered_surname.toLowerCase()) {
      founded = true;
      print('Студент: ${fullName}');
      print("Его оценки по предметам:");
      for (int k = 0; k < disciplines.length; k++) {
        print("${disciplines[k]}: ${grades[i][k]}");
      }
      double averg = average_counter(grades, i);
      print('Средний балл: ${averg}');
      String byThisCatrgory = which_category(averg);
      print('Категория: ${byThisCatrgory}');
    }
  }
      if (!founded) {
      print('${entered_surname} не найден');
    }
}
void unique_grades(students,grades) {
  Set<int> unique = {};
  for (var stGrades in grades) {
    for (var grade in stGrades) {
      unique.add(grade);
    }
  }
  print("Unqiue оценки: ${unique.toList()}");
}
void max_min_grade(students,grades,disciplines) {
  for (int k = 0; k < disciplines.length; k++) {
    int minGrade = grades[0][k];
    int maxGrade = grades[0][k];
    List<String> withMin = [];
    List<String> withMax = [];

  for (int i = 0; i < students.length; i++) {
    int grade = grades[i][k];

    if (grade < minGrade) {
      minGrade = grade;
      withMin = [students[i]];
    } else if (grade == minGrade) {
      withMin.add(students[i]);
    }
    if (grade > maxGrade) {
      maxGrade = grade;
      withMax = [students[i]];
    } else if (grade == maxGrade) {
      withMax.add(students[i]);
    }
  }
      print("Дисциплина: ${disciplines[k]}");
      print("Макс. оценка: ${maxGrade} у студента ${withMax}");
      print("Мин. оценка: ${minGrade} у студента ${withMin}");
  }  
}
void dvoechka(students,grades,disciplines) {
  for (int i = 0; i < students.length; i++) {
    int counterDvoechek = 0;
    String? disciplWithDvoechka;

    for (int k = 0; k < disciplines.length; k++) {
      if (grades[i][k] == 2){
        counterDvoechek++;
        disciplWithDvoechka = disciplines[k];
      }
    }
      if (counterDvoechek == 1) {
        print("Студент ${students[i]} с двоечкой по ${disciplWithDvoechka}");
      }
    }
}
void average_bigger_than_groups(grades,disciplines) {
  double totalSum = 0;
  int totalCount = 0;
  for (var studentsGrades in grades) {
    for (var grade in studentsGrades) {
      totalSum += grade;
      totalCount++;
    }
  }
  double groupAverage = totalSum / totalCount;

  List<String> unde = [];
  for (int k = 0; k < disciplines.length; k++) {
      double disAver = average_by_discipline(grades, k);
      if (disAver > groupAverage) {
        unde.add(disciplines[k]);
      }
  }
  if (unde.isNotEmpty) {
    print("Дисциплины со средним баллом выше общего: ");
    for (var displ in unde){
      print("${displ}");
    }
  } else {
    print("Нету дисциплины со средним баллом выше общего");
  }
}
void students_in_dif_category(students,grades) {
   int counterOfOtlichniki = 0;
   int counterOfHoroshisti = 0;
   int counterofOthers = 0;
   for (int i = 0; i < students.length; i++) {
    double studAver = average_counter(grades, i);
    which_category(studAver);
    String category = which_category(studAver);
    if (category == "Отличник") {
      counterOfOtlichniki++;
    } else if (category == "Хорошист") {
      counterOfHoroshisti++;
    } else if (category == "Остальные") {
      counterofOthers++;
    }
   }
    print("Отличников: ${counterOfOtlichniki}");
    print("Хорошистов: ${counterOfHoroshisti}");
    print("Остальных: ${counterofOthers}");
}