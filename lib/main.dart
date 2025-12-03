import 'package:flutter/material.dart';
import 'package:todo_app/themes/app_theme.dart';
import 'package:todo_app/views/screens/todo_screen.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const TodoScreen(),
    );
  }
}