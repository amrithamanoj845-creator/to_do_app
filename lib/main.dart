import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_app/model/task_model.dart';
import 'package:to_do_app/screens/home_screen.dart';

void main()async{
WidgetsFlutterBinding.ensureInitialized();

await Hive.initFlutter();

Hive.registerAdapter(TaskAdapter());
await Hive.openBox<Task>('tasks');


  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // title: 'Flutter Demo',
      // theme: ThemeData(
      //
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      home: HomeScreen(),
    );
  }
}

