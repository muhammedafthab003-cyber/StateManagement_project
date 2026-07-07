
import 'package:hive/hive.dart';
part 'student_model.g.dart';


@HiveType(typeId:0)
class Students extends HiveObject{
  @HiveField(0)
  String name;


@HiveField(1)
int age;

@HiveField(2)
String course;

@HiveField(3)
String place;



Students({
  required this.name,
  required this.age,
  required this.course,
  required this.place,

});
}