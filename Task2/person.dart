class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() => 'Name: $name, Address: $address';
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (var i = 0; i < courses.length; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  double getAverageGrade() {
    if (grades.isEmpty) return 0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }

  @override
  String toString() => 'Student: ${super.toString()}';
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  bool addCourse(String course) {
    if (courses.contains(course)) return false;
    courses.add(course);
    numCourses++;
    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) return false;
    courses.remove(course);
    numCourses--;
    return true;
  }

  @override
  String toString() => 'Teacher: ${super.toString()}';
}
