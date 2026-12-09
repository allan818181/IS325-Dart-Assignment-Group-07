# IS 325: Mobile Application Development, Dart Group Assignment

**Group number:** 07
**Programme:** BSc. Information Systems Management, Ardhi University
**Deadline:** 21 December 2026

## Group members

| S/N | Full name | Registration number |
|----:|-----------|---------------------|
| 1 | ALLAANUS MUGANYIZI DEUSDEDIT | 34415/T.2024 |
| 2 | BONIFAS LUCIA FELICHISMI | 34101/T.2024 |
| 3 | ELIZABETH FILBETH NDUNDU | 32588/T.2024 |
| 4 | KALIKALI FARAJA PETER | 32741/T.2024 |
| 5 | KIPELEKA TAMIRA HIJA | 33283/T.2024 |
| 6 | SIMWATA CHRISPIN MWANSANGA | 34383/T.2024 |
| 7 | YUSUPH JUMA | 32464/T.2024 |

## Repository structure

```
IS325-Dart-Assignment-Group-07/
├── question_1/main.dart   Student marks, total, average and result
├── question_2/main.dart   Even or odd, and even numbers from 1 to 100
├── question_3/main.dart   Add, subtract, multiply and divide with functions
├── question_4/main.dart   Ten student names: display, search and sort
├── question_5/main.dart   Student class with constructor and display method
└── README.md
```

## Requirements

- Dart SDK 3.0 or newer. Check with `dart --version`.
  The Dart SDK is also included with Flutter, so `flutter` users already have it.
- Download: https://dart.dev/get-dart

## Running the programs

Clone the repository and open a terminal in its folder:

```bash
git clone https://github.com/allan818181/IS325-Dart-Assignment-Group-07.git
cd IS325-Dart-Assignment-Group-07
```

Then run any question with `dart run`:

```bash
dart run question_1/main.dart
dart run question_2/main.dart
dart run question_3/main.dart
dart run question_4/main.dart
dart run question_5/main.dart
```

Questions 2, 3 and 4 ask for input while running. The input can also be given
on the command line, which is quicker during a demonstration:

```bash
dart run question_2/main.dart 27
dart run question_3/main.dart 24 6
dart run question_4/main.dart "Amina Juma"
```

## The questions

### Question 1: Student examination results

Stores a student's name, registration number, age and marks in five subjects.
It prints each subject with its grade, then the total marks, the average and
the result.

Grading used: A (70 to 100), B+ (60 to 69), B (50 to 59), C (40 to 49),
D (35 to 39), E (below 35). The pass mark is 40. The result is **PASS** when
the average and every subject are at least 40, **SUPPLEMENTARY** when the
average passes but one or more subjects are below 40, and **FAIL** when the
average is below 40.

### Question 2: Even or odd

Reads a whole number and states whether it is even or odd, using the remainder
after dividing by 2. It then uses a `for` loop to list all 50 even numbers
between 1 and 100, ten per line. Input that is not a whole number is rejected
and the user is asked again.

### Question 3: Arithmetic functions

Defines four functions, `add`, `subtract`, `multiply` and `divide`. Each takes
two numbers as parameters and returns the result. Division by zero is caught
and reported instead of stopping the program.

### Question 4: Student names in a List

Stores ten names in a `List<String>`, displays them, searches for a name typed
by the user and prints the list sorted alphabetically. The search ignores
capital letters, and if there is no exact match it shows names that contain the
text (for example, `mrema` finds `Grace Mrema`).

### Question 5: Student class

Defines a `Student` class with `name`, `registrationNumber`, `age` and
`course`, a constructor, and a `displayInfo()` method. Five `Student` objects
are created and their details are displayed.

## Sample output

Question 3 with the numbers 24 and 6:

```
Results for 24 and 6
------------------------------------
Addition       : 24 + 6 = 30
Subtraction    : 24 - 6 = 18
Multiplication : 24 x 6 = 144
Division       : 24 / 6 = 4
```

Question 2 with the number 27:

```
27 is an ODD number.

Even numbers between 1 and 100:
   2   4   6   8  10  12  14  16  18  20
  22  24  26  28  30  32  34  36  38  40
  42  44  46  48  50  52  54  56  58  60
  62  64  66  68  70  72  74  76  78  80
  82  84  86  88  90  92  94  96  98 100
Count: 50 even numbers
```

The student names and registration numbers used inside the programs are
sample data for demonstration only.
