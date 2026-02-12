class Teacher {
  String? name;
  int? age;
  String? subject;
  double? salary;

  //constructor
  Teacher(String name, int age, String subject, double salary){
    this.name = name;
    this.age = age;
    this.subject = subject;
    this.salary = salary;
  } 
}

void main(){
  var t1 = Teacher('SuperAom',20,'7K',250000);
  var t2 = Teacher('SuperBon',30,'One Championship',100000);
  show(t1);
  show(t2);
}

void show(Teacher teach){
  print('Name : ${teach.name}');
  print('Age : ${teach.age}');
  print('Subject : ${teach.subject}');
  print('Salary : ${teach.salary}');
  print('============================');
}