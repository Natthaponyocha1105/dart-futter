class Student {
  final int? id;
  final String name;
  final int age;

  Student({this.id, required this.name, required this.age});

  //แปลง object เป็นข้อมูลรูปแบบ map ตรงกับ column
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
    };
  }
  //แปลงข้อมูลรูปแบบ map เป็น object Student
  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      name: map['name'],
      age: map['age'],
    );
  }
}
