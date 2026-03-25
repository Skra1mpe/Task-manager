import 'package:flutter/material.dart';
import 'screens/task_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task App',
      theme: ThemeData(
        brightness: _isDark ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.blue,
      ),
      home: TaskListScreenWithTheme(
        onToggleTheme: _toggleTheme,
        isDarkMode: _isDark,
      ),
    );
  }
}

class TaskListScreenWithTheme extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const TaskListScreenWithTheme({
    Key? key,
    required this.onToggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBar(
            title: const Text('Task Manager'),
            actions: [
              IconButton(
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: onToggleTheme,
              ),
            ],
          ),
          const Expanded(child: TaskListScreen()),
        ],
      ),
    );
  }
}
