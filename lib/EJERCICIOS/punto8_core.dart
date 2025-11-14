// ignore_for_file: avoid_print
/// Clase Base: Persona
abstract class Person {
  String name;
  Person({required this.name});

  String getRole();
  void introduce() {
    print("Soy $name. Mi rol: ${getRole()}.");
  }
}

class Student extends Person {
  int studentId;
  Student({required super.name, required this.studentId});

  @override
  String getRole() => 'Estudiante';
}

class Teacher extends Person {
  String subject;
  Teacher({required super.name, required this.subject});

  @override
  String getRole() => 'Profesor de $subject';
}

class Classroom {
  final List<Person> members = [];

  void addMember(Person person) {
    members.add(person);
  }

  void listMembers() {
    print("\n--- Miembros del Aula ---");
    for (var member in members) {
      member.introduce();
    }
  }

  void countRoles() {
    int students = members.whereType<Student>().length;
    int teachers = members.whereType<Teacher>().length;
    print('\nRoles: $students Estudiantes, $teachers Profesores.');
  }
}

void demoPunto8() {
  final teacher = Teacher(name: "Dr. Elena García", subject: "Matemáticas");
  final student1 = Student(name: "Luis Torres", studentId: 101);
  final student2 = Student(name: "Ana Soto", studentId: 102);

  final aulaDart = Classroom();
  aulaDart.addMember(teacher);
  aulaDart.addMember(student1);
  aulaDart.addMember(student2);

  aulaDart.listMembers();
  aulaDart.countRoles();
}

void main(List<String> args) {
  demoPunto8();
}
