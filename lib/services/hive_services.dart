import 'package:hive/hive.dart';
import '../model/student_model.dart';


class HiveServices {
  static const String boxName = "students";

  static Box<Students> getBox(){
    return Hive.box<Students>(boxName);
  }
  static Future<void>addStudents(Students students)async{
    await getBox().add(students);
  }
  static List<Students>getStudents(){
    return getBox().values.toList();
  }
  static Future<void>updateStudents(int index,Students students)async{
    await getBox().putAt(index, students);
  }
  static Future<void> deleteStudents(int index)async{
    await getBox().deleteAt(index);
  }
}