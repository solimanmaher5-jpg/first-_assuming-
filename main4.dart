import 'dart:io';

List<person> ListOFpersons = [];

abstract class person {
  static int _counter = 1;
  final int id;
  late String name;
  late String department;

  person({required this.id, required this.name, required this.department});

  void printDetai();

  static int generateID() {
    return _counter++;
  }

  bool hasId(int personId) {
    return this.id == personId;
  }
}

class Student extends person {
  late int level;
  late double _gpa;
  double get gpa => _gpa;

  set setgpa(double StudentGPA) {
    if (StudentGPA >= 0 && StudentGPA <= 100) {
      _gpa = StudentGPA;
    } else {
      throw Exception("GPA must be between 0 and 100");
    }
  }

  Student({
    required super.id,
    required super.name,
    required super.department,
    required this.level,
    required double StudentGPA
  }){
    this.setgpa = StudentGPA;
  }
  Student.Guest(): this.level = 1, this._gpa = 0, super(id: 0, name: 'Unknow', department: 'Unknow');
      
  @override
  void printDetai() {
    print(
      'Student: ID:${super.id},Name:${super.name},Department:${super.department},Level:${this.level},Gpa:${this._gpa}',
    );
  }
}

class Doctors extends person {
  late int Salary;
  Doctors({
    required super.id,
    required super.name,
    required super.department,
    required this.Salary,
  });
  @override
  void printDetai() {
    print(
      'Doctor: ID:${super.id},Name:${super.name},Department:${super.department},salary: ${this.Salary}',
    );
  }
}

void main() {
  String appName = "stuent Managment";
  print(appName);
  bool work = true;
  while (work) {
    ShowMessage();
    stdout.write("choose Number:");
    String number = stdin.readLineSync() ?? "";
    switch (number) {
      case "1":
        addStudent();
        break;
      case "2":
        removeperson();
        break;
      case "3":
        Showperson();
        break;
      case "4":
        findPerson();
        break;
      case "5":
        addGuestStudent();
        break;
      case "6":
        addDoctor();
        break;
      case "7":
        work = false;
        break;
      default:
        print("invalid Number");
        break;
    }
  }
}

void ShowMessage() {
  print("choose 1 to Add Student");
  print("choose 2 to Remove Student");
  print("choose 3 to Show Student");
  print("choose 4 to Find Student");
  print("choose 5 to Add Guest Student");
  print("choose 6 to Add Doctor");
  print("choose 7 to Stop the System");
  stdout.write("choose Number");
}

void addStudent() {
  stdout.write("Enter Name");
  String fullName = stdin.readLineSync() ?? "";

  stdout.write("Enter Level:");
  int studentlevel = int.tryParse(stdin.readLineSync() ?? "") ?? 1;

  stdout.write("Enter Department");
  String studentdepartment = stdin.readLineSync() ?? "";

  stdout.write("Enter Gpa:");
  double studentgpa = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;

  try{
  ListOFpersons.add(
    Student(
      id: person.generateID(),
      name: fullName,
      level: studentlevel, 
      department: studentdepartment,
      StudentGPA: studentgpa
      ));
    print('Students Add successful');
    } catch (e) {
     print(e);
    }
}

 


void addDoctor() {
  stdout.write("Enter Name");
  String fullName = stdin.readLineSync() ?? "";

  stdout.write("Enter Department");
  String doctordepartment = stdin.readLineSync() ?? "";

  stdout.write("Enter Salary:");
  int doctorsalary = int.tryParse(stdin.readLineSync() ?? "") ?? 1;

  ListOFpersons.add(
    Doctors(
      id: person.generateID(),
      name: fullName,
      department: doctordepartment,
      Salary: doctorsalary,
    ));
  print('Doctor Add successful');
}

void addGuestStudent() {
  ListOFpersons.add(Student.Guest());
  print('Guect Student Add successful ');
}

void removeperson() {
  stdout.write("Enter ID:");
  int? id = int.tryParse(stdin.readLineSync() ?? "");
  if (id == null) {
    print("invalid");
    return;
  }
  ListOFpersons.removeWhere((person) => person.hasId(id));
  print("Remove Done");
}

void Showperson() {
  if (ListOFpersons.isEmpty) {
    print("the list is empty");
    return;
  }

  for(person student in ListOFpersons){
    student.printDetai();
  }
}

void findPerson(){
  if(ListOFpersons.isEmpty){
    print("The List is empty");
    return;
  }

  stdout.write("Enter ID:");
  int? id =int.tryParse(stdin.readLineSync() ?? "");
  if(id==null){
    print("Invalid");
    return;
  }

  for(person Student in ListOFpersons){
    if(Student.hasId(id)){
      Student.printDetai();
      return;
    }
  }
  print("Student Is not found");
  }
