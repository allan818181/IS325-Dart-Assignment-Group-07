// Question 4: Student names in a List.
//
// Stores ten student names, displays them, searches for one student and sorts
// the names alphabetically. The name to search for can be typed when asked or
// passed on the command line: dart run question_4/main.dart "Amina Juma"

import 'dart:io';

void main(List<String> arguments) {
  List<String> students = [
    'Neema Mushi',
    'Baraka Mwakyusa',
    'Amina Juma',
    'Daudi Massawe',
    'Rehema Kileo',
    'Emmanuel Shirima',
    'Fatuma Hamisi',
    'Joseph Mollel',
    'Grace Mrema',
    'Hassani Mfinanga',
  ];

  print('All students (${students.length}):');
  printList(students);

  String target;
  if (arguments.isNotEmpty) {
    target = arguments.join(' ');
  } else {
    stdout.write('\nEnter the name of the student to search for: ');
    target = stdin.readLineSync()?.trim() ?? '';
  }
  search(students, target);

  // Sort a copy so the original order is kept.
  List<String> sorted = List.of(students)
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  print('\nStudents in alphabetical order:');
  printList(sorted);
}

void printList(List<String> names) {
  for (int i = 0; i < names.length; i++) {
    print('${(i + 1).toString().padLeft(3)}. ${names[i]}');
  }
}

/// Looks for an exact match first (ignoring case). If there is none, shows
/// any names that contain the text, so "mrema" also finds "Grace Mrema".
void search(List<String> names, String target) {
  if (target.isEmpty) {
    print('No name entered, search skipped.');
    return;
  }

  String wanted = target.toLowerCase();
  int index = names.indexWhere((n) => n.toLowerCase() == wanted);

  if (index != -1) {
    print('Found: ${names[index]} is number ${index + 1} on the list.');
    return;
  }

  List<String> partial = names
      .where((n) => n.toLowerCase().contains(wanted))
      .toList();
  if (partial.isEmpty) {
    print('"$target" is not on the list.');
  } else {
    print('No exact match for "$target". Close matches: ${partial.join(', ')}');
  }
}
