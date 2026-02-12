import 'dart:convert';

class Animal{
  String? name;
  int? age;

  Animal(this.name , this.age);

  Animal.fromJson(Map <String, dynamic> json){
    name = json['name'];
    age = json['age'];

  }

  Animal.fromJsonString(String jsonString){
    Map<String , dynamic> json = jsonDecode(jsonString);
    name = json['name'];
    age = json['age'];
  }
}

void main(){
  var am1 = Animal('Tony',10);
  print('Name : ${am1.name} | Age : ${am1.age}');

  Map<String , dynamic> data = {'name' : 'Jerry' , 'age' : 1};
  var am2 = Animal.fromJson(data);
  print('Name : ${am2.name} | Age : ${am2.age}');

  String jsonString = '{"name" : "Jaew" , "age" : 3}';
  var am3 = Animal.fromJsonString(jsonString);
  print('Name : ${am3.name} | Age : ${am3.age}');   
}