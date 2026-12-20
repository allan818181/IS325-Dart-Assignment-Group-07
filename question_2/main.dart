// Question 2: Even or odd, then all even numbers from 1 to 100.
import 'dart:io';

void main() {
  stdout.write('Enter a whole number: ');
  int? number = int.tryParse(stdin.readLineSync()?.trim() ?? '');
  if (number == null) {
    print('That is not a whole number.');
    return;
  }
  print(number % 2 == 0 ? '$number is EVEN' : '$number is ODD');

  print('\nEven numbers between 1 and 100:');
  for (int i = 1; i <= 100; i++) {
    if (i % 2 == 0) stdout.write('$i ');
  }
  print('');
}
