import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/student_model.dart';
import '../viewmodel/student_provider.dart';

class AddStudent extends StatefulWidget {
  final Students? student;
  final int? index;

  AddStudent({
    super.key,
    this.student,
    this.index,
  });

  @override
  State<AddStudent> createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController agecontroller = TextEditingController();
  final TextEditingController coursecontroller = TextEditingController();
  final TextEditingController placecontroller = TextEditingController();
  

  @override
  void initState() {
    super.initState();

    if (widget.student != null) {
      namecontroller.text = widget.student!.name;
      agecontroller.text = widget.student!.age.toString();
      coursecontroller.text = widget.student!.course;
      placecontroller.text = widget.student!.place;
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null
              ? "Add Student"
              : "Edit Student",
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                labelText: "Student Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: agecontroller,
              decoration: InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: coursecontroller,
              decoration: InputDecoration(
                labelText: "Course",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: placecontroller,
              decoration: InputDecoration(
                labelText: "Place",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15,),
            
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                ),
                onPressed: () async {
                  if (namecontroller.text.isEmpty ||
                      agecontroller.text.isEmpty ||
                      coursecontroller.text.isEmpty ||
                      placecontroller.text.isEmpty) {
                    return;
                  }

                  final student = Students(
                    name: namecontroller.text,
                    age: int.parse(agecontroller.text),
                    course: coursecontroller.text,
                    place: placecontroller.text,
                    
                  );

                  if (widget.student == null) {
                    await context
                        .read<StudentProvider>()
                        .addstudents(student);
                  } else {
                    await context
                        .read<StudentProvider>()
                        .updatestudents(
                          widget.index!,
                          student,
                        );
                  }

                  Navigator.pop(context);
                },
                child: Text(
                  widget.student == null
                      ? "Save Student"
                      : "Update Student",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}