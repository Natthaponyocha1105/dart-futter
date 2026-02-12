import 'package:flutter/material.dart';
import 'package:sqlite_crud_app/screens/student_dialog.dart';
import '../database/database_helper.dart';
import '../models/student.dart';

class StudentScreen extends StatefulWidget {
  const StudentScreen({super.key});

  @override
  State<StudentScreen> createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    students = await DatabaseHelper.instance.getStudents();
    setState(() {
      students = students;
    });
  }

  Future<void> addStudent() async {
    final Student? student = await showDialogAdd(context);
    
    if (student != null){
      await DatabaseHelper.instance.insertStudent(student);
      loadData();
    }
  }

  Future<void> deleteStudent(int id) async {
    await DatabaseHelper.instance.deleteStudent(id);
    loadData();
  }

  Future<void> editStudent(BuildContext context, Student student) async {
    final Student? updateStd = await showDialogEdit(context, student);
    
    if (updateStd != null){
      await DatabaseHelper.instance.updateStudent(updateStd);
      loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SQLite CRUD Example')),
      floatingActionButton: FloatingActionButton(
        onPressed: addStudent,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return ListTile(
            title: Text(student.name),
            subtitle: Text('Age: ${student.age}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    editStudent(context, student);
                  },
                  icon: Icon(Icons.edit)),

                IconButton(icon: const Icon(Icons.delete),
                  onPressed: () => deleteStudent(student.id!),
                  )
                  //ปุ่มลบ
              ]
                ),
              
            );
          
        },
      ),
    );
  }
}
