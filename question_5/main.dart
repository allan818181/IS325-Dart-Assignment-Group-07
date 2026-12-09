// Question 5: The Student class.
//
// A Student has a name, registration number, age and course. The class has a
// constructor and a method that displays the student's information. Five
// Student objects are created and displayed.

class Student {
  String name;
  String registrationNumber;
  int age;
  String course;

  Student(this.name, this.registrationNumber, this.age, this.course);

  void displayInfo() {
    print('Name                : $name');
    print('Registration number : $registrationNumber');
    print('Age                 : $age');
    print('Course              : $course');
  }
}

void main() {
  List<Student> students = [
    Student(
      'Neema John Mushi',
      '10001/T.2024',
      21,
      'BSc. Information Systems Management',
    ),
    Student(
      'Baraka Peter Mwakyusa',
      '10002/T.2024',
      22,
      'BSc. Computer Systems and Networks',
    ),
    Student(
      'Amina Said Juma',
      '10003/T.2024',
      20,
      'BSc. Information Systems Management',
    ),
    Student(
      'Daudi Elia Massawe',
      '10004/T.2024',
      23,
      'BSc. Computer Systems and Networks',
    ),
    Student(
      'Rehema Ally Kileo',
      '10005/T.2024',
      21,
      'BSc. Information Systems Management',
    ),
  ];

  print('STUDENT INFORMATION');
  for (int i = 0; i < students.length; i++) {
    print('\nStudent ${i + 1}');
    print('-' * 40);
    students[i].displayInfo();
  }
  print('\nTotal students: ${students.length}');
}
