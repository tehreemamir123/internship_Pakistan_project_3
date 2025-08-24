import 'package:flutter/material.dart';
import 'package:todo_app/screens/add_edit_task.dart';
import 'package:todo_app/screens/home%20screen.dart';
import 'package:todo_app/screens/splashscreen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My ToDo App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C1C1C),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4E342E),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF6D4C41),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/home': (_) => const HomeScreen(),
        '/add': (_) => const AddEditTaskScreen(),
      },
    );
  }
}

class Task {
  String title;
  String description;
  bool isCompleted;
  Task({required this.title, required this.description, this.isCompleted = false});
}
