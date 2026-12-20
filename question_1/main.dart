// Question 1: Student marks, total, average and examination result.

void main() {
  String name = 'Neema John Mushi';
  String regNo = '10001/T.2024';
  int age = 21;
  Map<String, double> marks = {
    'Mobile Application Development': 78,
    'Database Management Systems': 64,
    'Computer Networks': 55,
    'Systems Analysis and Design': 71,
    'Research Methods': 47,
  };

  double total = marks.values.reduce((a, b) => a + b);
  double average = total / marks.length;

  print('Name: $name\nReg. No: $regNo\nAge: $age\n');
  marks.forEach((subject, mark) => print('$subject: $mark (${grade(mark)})'));
  print('\nTotal: $total / ${marks.length * 100}');
  print('Average: ${average.toStringAsFixed(2)} (${grade(average)})');
  print('Result: ${average >= 40 ? 'PASS' : 'FAIL'}');
}

String grade(double mark) {
  if (mark >= 70) return 'A';
  if (mark >= 60) return 'B+';
  if (mark >= 50) return 'B';
  if (mark >= 40) return 'C';
  if (mark >= 35) return 'D';
  return 'E';
}
