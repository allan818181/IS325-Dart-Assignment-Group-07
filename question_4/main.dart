// Question 4: Ten student names in a List: display, search and sort.
import 'dart:io';

void main() {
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

  print('All students:');
  students.forEach(print);

  stdout.write('\nEnter a name to search: ');
  String name = stdin.readLineSync()?.trim() ?? '';
  int index = students.indexWhere((s) => s.toLowerCase() == name.toLowerCase());
  print(
    index == -1
        ? '$name was not found'
        : '${students[index]} found at position ${index + 1}',
  );

  students.sort();
  print('\nSorted alphabetically:');
  students.forEach(print);
}
