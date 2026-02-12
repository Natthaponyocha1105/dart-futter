class Employee{
  String name;
  int age;
  String position;
  double salary;

  Employee(this.name, this.age, [this.position="N/A", this.salary=0]){

  }
}

class Staff{
  String name;
  int age;
  String position;
  double salary;

  Staff({this.name='N/A', this.age=0, this.position="N/A", this.salary=0});
}

void main(){
  var emp1 = Employee("Veeve", 20);
  var emp2 = Employee("Song Johun", 18 ,"Midlane" ,110000);
  var emp3 = Employee("Thinkvision", 20 ,"Midlane");

  var st1 = Staff();
  var st2 = Staff(salary: 25, name: 'Noodle');
  var st3 = Staff(age: 30, name:'Mama' , salary: 20);

  //print('Name : ${emp1.name} , Age : ${emp1.age} , Position : ${emp1.position} , Saraly : ${emp1.salary}');
  showEmp(emp1); 
  showEmp(emp2);
  showEmp(emp3);
  showLine();
  showSt(st1) ; showSt(st2) ; showSt(st3) ;
}

void showSt(Staff e){
  print('Name : ${e.name} , Age : ${e.age} , Position : ${e.position} , Saraly : ${e.salary}');
}

void showEmp(Employee e){
  print('Name : ${e.name} , Age : ${e.age} , Position : ${e.position} , Saraly : ${e.salary}');
}

void showLine(){
  print('=============================================================');
}
