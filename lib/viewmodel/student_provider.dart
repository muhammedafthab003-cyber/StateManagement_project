import 'package:flutter/material.dart';
import '../model/student_model.dart';
import '../services/hive_services.dart';

class  StudentProvider extends ChangeNotifier{
  List<Students>students=[];


void loadStudents(){
  students= HiveServices.getStudents();
  notifyListeners();
}
Future<void>addstudents(Students students)async{
  await HiveServices.addStudents(students);
  loadStudents();
}
Future<void>updatestudents(int index, Students students )async{
  await HiveServices.updateStudents(index,students);
  loadStudents();
}
Future<void>deleteStudents(int  index)async{
  await HiveServices.deleteStudents(index);
  loadStudents();
}
}