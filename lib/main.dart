import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'model/student_model.dart';
import 'view/home_screen.dart';
import 'viewmodel/student_provider.dart';
import 'services/hive_services.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(StudentsAdapter());

  await Hive.openBox<Students>(HiveServices.boxName);

  runApp(
    ChangeNotifierProvider(
      create: (context)=>StudentProvider()..loadStudents(),
      child: const MyApp(),
    )
  );
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomeScreen() ,
    );
  }
}