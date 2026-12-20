// Question 5: Student class with a constructor and a display method.

class Student {
  String name;
  String regNo;
  int age;
  String course;

  Student(this.name, this.regNo, this.age, this.course);

  void display() =>
      print('Name: $name | Reg. No: $regNo | Age: $age | Course: $course');
}

void main() {
  List<Student> students = [
    Student('Neema John Mushi', '10001/T.2024', 21, 'BSc. ISM'),
    Student('Baraka Peter Mwakyusa', '10002/T.2024', 22, 'BSc. CSN'),
    Student('Amina Said Juma', '10003/T.2024', 20, 'BSc. ISM'),
    Student('Daudi Elia Massawe', '10004/T.2024', 23, 'BSc. CSN'),
    Student('Rehema Ally Kileo', '10005/T.2024', 21, 'BSc. ISM'),
  ];

  for (Student s in students) {
    s.display();
  }
}
