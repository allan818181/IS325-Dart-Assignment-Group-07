// Question 2: Even or odd.
//
// Reads a whole number, says whether it is even or odd, then lists every even
// number from 1 to 100.
//
// The number can be typed when the program asks for it, or passed on the
// command line, for example: dart run question_2/main.dart 27

import 'dart:io';

void main(List<String> arguments) {
  int number = arguments.isNotEmpty
      ? parseOrExit(arguments.first)
      : readNumber('Enter a whole number: ');

  if (isEven(number)) {
    print('$number is an EVEN number.');
  } else {
    print('$number is an ODD number.');
  }

  print('\nEven numbers between 1 and 100:');
  List<int> evens = [];
  for (int i = 1; i <= 100; i++) {
    if (isEven(i)) {
      evens.add(i);
    }
  }

  // Ten numbers per line so the list is easy to read.
  for (int start = 0; start < evens.length; start += 10) {
    int end = start + 10 > evens.length ? evens.length : start + 10;
    print(evens.sublist(start, end).map((n) => n.toString().padLeft(4)).join());
  }
  print('Count: ${evens.length} even numbers');
}

bool isEven(int number) => number % 2 == 0;

/// Keeps asking until the user types a valid whole number.
int readNumber(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    if (input == null) {
      print('\nNo input received.');
      exit(1);
    }
    int? value = int.tryParse(input.trim());
    if (value != null) return value;
    print('"$input" is not a whole number. Please try again.');
  }
}

int parseOrExit(String text) {
  int? value = int.tryParse(text.trim());
  if (value == null) {
    print('"$text" is not a whole number.');
    exit(1);
  }
  return value;
}
