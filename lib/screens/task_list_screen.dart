import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({Key? key}) : super(key: key);

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _tasks.addAll([
      Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Підготувати домашнє',
        description: 'Написати UI для завдань у Flutter.',
        category: 'Навчання',
        date: DateTime.now(),
      ),
      Task(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        title: 'Прочитати документацію',
        description: 'Ознайомитись із методами відображення списків.',
        category: 'Робота',
        date: DateTime.now().add(const Duration(days: 1)),
      ),
      Task(
        id: (DateTime.now().millisecondsSinceEpoch + 2).toString(),
        title: 'Запустити тестовий проект',
        description: 'Переконатися, що додаток працює.',
        category: 'Особисте',
        date: DateTime.now().add(const Duration(days: 2)),
      ),
    ]);
  }

  void _toggleTaskStatus(String id) {
    setState(() {
      final index = _tasks.indexWhere((task) => task.id == id);
      if (index != -1) {
        _tasks[index].isCompleted = !_tasks[index].isCompleted;
        debugPrint(
          'Статус задачі ${_tasks[index].title}: ${_tasks[index].isCompleted}',
        );
      }
    });
  }

  void _deleteTask(String id) {
    setState(() {
      _tasks.removeWhere((task) => task.id == id);
      debugPrint('Видалено задачу: $id');
    });
  }

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
      debugPrint('Додано нову задачу: ${task.title}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мої завдання'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Пошук буде реалізовано пізніше')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
            child: ListTile(
              leading: Checkbox(
                value: task.isCompleted,
                onChanged: (_) => _toggleTaskStatus(task.id),
              ),
              title: Text(task.title),
              subtitle: Text(
                'Створено: ${task.date.toLocal().toString().split(' ').first}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    task.category == 'Робота'
                        ? Icons.work
                        : task.category == 'Особисте'
                        ? Icons.person
                        : Icons.school,
                    color: Colors.blue,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteTask(task.id),
                  ),
                ],
              ),
              onTap: () async {
                final updated = await Navigator.push<Task?>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TaskDetailScreen(task: task),
                  ),
                );
                if (updated != null) {
                  // пока не используем обновление, просто выводим
                  debugPrint('Повернулись з detail: ${updated.title}');
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push<Task?>(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );
          if (newTask != null) {
            _addTask(newTask);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
