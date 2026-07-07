import 'package:flutter/material.dart';
import 'package:flutter_application_2/view/add_student.dart';
import 'package:flutter_application_2/viewmodel/student_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentProvider = context.watch<StudentProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title:  Text(
          "Student Records",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: (){
          Navigator.push(context, 
          MaterialPageRoute(builder: (context)=>AddStudent(),
          ),
          );
        },
        child: Icon(Icons.add,color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [

            Container(
              padding: EdgeInsets.symmetric(horizontal:15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search Student",
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            SizedBox(height: 20,),
            Expanded(
              child: ListView.builder(
                itemCount: studentProvider.students.length,
                itemBuilder: (context,index){
                  return Card(
                    margin: EdgeInsets.only(bottom: 15),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Row(
                        children: [

                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.indigo,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 15,),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (studentProvider.students[index].name),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5,),
                                Text("Age : ${studentProvider.students[index].age}"),
                                SizedBox(height: 5,),
                                Text(studentProvider.students[index].course),
                                SizedBox(height: 5,),
                                Text(studentProvider.students[index].place),
                              
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: (){
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context)=>AddStudent(
                                        student: studentProvider.students[index],
                                        index: index,
                                      )
                                    )
                                  );
                                },
                                icon: Icon(
                                  Icons.edit,
                                  color: Colors.green,
                                ),
                              ),
                              IconButton(
                                onPressed: (){
                                  studentProvider.deleteStudents(index);
                                },
                                icon: Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}