import 'package:flutter/material.dart';

import '../main.dart';
import 'add_edit_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];

  void _addTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
    );
    if (result != null && result is Task) {
      setState(() => _tasks.add(result));
    }
  }

  void _editTask(int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: _tasks[index])),
    );
    if (result != null && result is Task) {
      setState(() => _tasks[index] = result);
    }
  }

  void _deleteTask(int index) {
    setState(() => _tasks.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final pending = _tasks.where((t) => !t.isCompleted).toList();
    final completed = _tasks.where((t) => t.isCompleted).toList();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1C1C1C), Color(0xFF4E342E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text("My ToDo App")),
        floatingActionButton: FloatingActionButton(
          onPressed: _addTask,
          child: const Icon(Icons.add),
        ),
        body: _tasks.isEmpty
            ? const Center(
          child: Text(
            "No tasks yet! Tap + to add.",
            style: TextStyle(color: Colors.white70),
          ),
        )
            : ListView(
          children: [
            if (pending.isNotEmpty) _section("Pending"),
            ...pending.map((t) => _taskTile(t, pending.indexOf(t))),
            if (completed.isNotEmpty) _section("Completed"),
            ...completed.map((t) => _taskTile(t, _tasks.indexOf(t))),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.brown,
        ),
      ),
    );
  }

  Widget _taskTile(Task task, int index) {
    return Dismissible(
      key: ValueKey(task.title),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _deleteTask(index),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        color: const Color(0xFF2E2E2E),
        child: ListTile(
          leading: Checkbox(
            activeColor: Colors.white,
            value: task.isCompleted,
            onChanged: (v) => setState(() => task.isCompleted = v ?? false),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              color: Colors.white,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text(
            task.description,
            style: const TextStyle(color: Colors.white70),
          ),
          onTap: () => _editTask(index),
        ),
      ),
    );
  }
}
