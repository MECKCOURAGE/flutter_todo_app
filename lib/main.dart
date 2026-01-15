import 'package:flutter/material.dart';
import 'package:todo_app/screens/intro_page.dart';
import 'package:todo_app/screens/to_do.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter("hive_box");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch : Colors.teal,
      ),
      initialRoute: 'intro',
      routes : {
        'intro' : (context) => IntroPage(),
        'tasks' : (context) => TodoPage()
      }
    );
  }
}