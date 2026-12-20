// Question 3: Addition, subtraction, multiplication and division with functions.
import 'dart:io';

double add(double a, double b) => a + b;
double subtract(double a, double b) => a - b;
double multiply(double a, double b) => a * b;
double divide(double a, double b) => a / b;

double readNumber(String prompt) {
  stdout.write(prompt);
  return double.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;
}

void main() {
  double a = readNumber('Enter the first number: ');
  double b = readNumber('Enter the second number: ');

  print('$a + $b = ${add(a, b)}');
  print('$a - $b = ${subtract(a, b)}');
  print('$a x $b = ${multiply(a, b)}');
  print(b == 0 ? 'Cannot divide by zero' : '$a / $b = ${divide(a, b)}');
}
