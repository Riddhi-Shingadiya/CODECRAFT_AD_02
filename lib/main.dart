import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/todo_screen.dart';
import 'screens/start_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  bool seen = prefs.getBool('seenOnboarding') ?? false;

  runApp(ToDoApp(seen));
}

class ToDoApp extends StatelessWidget {
  final bool seen;

  const ToDoApp(this.seen, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: seen ? const ToDoScreen() : const StartScreen(),
    );
  }
}