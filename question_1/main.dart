// Question 1: Student examination results.
//
// Stores a student's name, registration number, age and the marks for five
// subjects, then works out the total, the average and the final result.

const int passMark = 40;

void main() {
  String name = 'Neema John Mushi';
  String registrationNumber = '10001/T.2024';
  int age = 21;

  Map<String, double> marks = {
    'Mobile Application Development': 78,
    'Database Management Systems': 64,
    'Computer Networks': 55,
    'Systems Analysis and Design': 71,
    'Research Methods': 47,
  };

  double total = 0;
  for (double mark in marks.values) {
    total += mark;
  }
  double average = total / marks.length;

  print('STUDENT EXAMINATION RESULTS');
  print('=' * 52);
  print('Name                : $name');
  print('Registration number : $registrationNumber');
  print('Age                 : $age');
  print('-' * 52);
  print('${'Subject'.padRight(34)}${'Marks'.padLeft(7)}${'Grade'.padLeft(8)}');
  print('-' * 52);

  List<String> failedSubjects = [];
  marks.forEach((subject, mark) {
    print(
      '${subject.padRight(34)}'
      '${mark.toStringAsFixed(0).padLeft(7)}'
      '${grade(mark).padLeft(8)}',
    );
    if (mark < passMark) {
      failedSubjects.add(subject);
    }
  });

  print('-' * 52);
  print(
    'Total marks   : ${total.toStringAsFixed(0)} out of ${marks.length * 100}',
  );
  print('Average marks : ${average.toStringAsFixed(2)}');
  print('Overall grade : ${grade(average)}');
  print('Result        : ${result(average, failedSubjects)}');

  if (failedSubjects.isNotEmpty) {
    print('Supplementary in: ${failedSubjects.join(', ')}');
  }
}

/// Letter grade for a mark out of 100.
String grade(double mark) {
  if (mark >= 70) return 'A';
  if (mark >= 60) return 'B+';
  if (mark >= 50) return 'B';
  if (mark >= 40) return 'C';
  if (mark >= 35) return 'D';
  return 'E';
}

/// A student passes when the average is at least the pass mark and no single
/// subject is below it. A student with a good average but one or more failed
/// subjects sits a supplementary examination in those subjects.
String result(double average, List<String> failedSubjects) {
  if (average < passMark) return 'FAIL';
  if (failedSubjects.isNotEmpty) return 'SUPPLEMENTARY';
  return 'PASS';
}
