// Question 3: Arithmetic with functions.
//
// Four functions (add, subtract, multiply, divide) each take two numbers as
// parameters and return the result. The two numbers can be typed when asked
// or passed on the command line: dart run question_3/main.dart 24 6

import 'dart:io';

double add(double a, double b) {
  return a + b;
}

double subtract(double a, double b) {
  return a - b;
}

double multiply(double a, double b) {
  return a * b;
}

double divide(double a, double b) {
  if (b == 0) {
    throw ArgumentError('Division by zero is not allowed.');
  }
  return a / b;
}

void main(List<String> arguments) {
  double first;
  double second;

  if (arguments.length >= 2) {
    first = parseOrExit(arguments[0]);
    second = parseOrExit(arguments[1]);
  } else {
    first = readNumber('Enter the first number: ');
    second = readNumber('Enter the second number: ');
  }

  print('\nResults for ${format(first)} and ${format(second)}');
  print('-' * 36);
  print(
    'Addition       : ${format(first)} + ${format(second)} = ${format(add(first, second))}',
  );
  print(
    'Subtraction    : ${format(first)} - ${format(second)} = ${format(subtract(first, second))}',
  );
  print(
    'Multiplication : ${format(first)} x ${format(second)} = ${format(multiply(first, second))}',
  );

  try {
    print(
      'Division       : ${format(first)} / ${format(second)} = ${format(divide(first, second))}',
    );
  } on ArgumentError catch (e) {
    print('Division       : ${e.message}');
  }
}

/// Shows whole numbers without ".0" and other numbers to at most 4 decimals.
String format(double value) {
  if (value == value.roundToDouble()) return value.toInt().toString();
  return double.parse(value.toStringAsFixed(4)).toString();
}

double readNumber(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    if (input == null) {
      print('\nNo input received.');
      exit(1);
    }
    double? value = double.tryParse(input.trim());
    if (value != null) return value;
    print('"$input" is not a number. Please try again.');
  }
}

double parseOrExit(String text) {
  double? value = double.tryParse(text.trim());
  if (value == null) {
    print('"$text" is not a number.');
    exit(1);
  }
  return value;
}
