import 'package:flutter/material.dart';
import '../EJERCICIOS/Punto3_core.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _todo = TodoList();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _addTask() {
    final title = _titleController.text.trim();
    final desc = _descController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingrese un título para la tarea')),
      );
      return;
    }
    setState(() {
      _todo.addTask(Task(title: title, description: desc));
      _titleController.clear();
      _descController.clear();
    });
  }

  void _toggleComplete(Task task) {
    setState(() {
      task.completed = !task.completed;
    });
  }

  void _deleteTask(Task task) {
    setState(() {
      _todo.deleteTask(task.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _todo.tasks;
    return Scaffold(
      appBar: AppBar(title: const Text('Gestor de Tareas'), backgroundColor: Colors.indigo),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.task, size: 80, color: Colors.indigo),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _addTask,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text('Agregar Tarea', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
            if (tasks.isEmpty)
              const Center(child: Text('No hay tareas. Agrega una para comenzar.'))
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final t = tasks[index];
                  return Card(
                    child: ListTile(
                      leading: IconButton(
                        icon: Icon(t.completed ? Icons.check_box : Icons.check_box_outline_blank, color: t.completed ? Colors.green : null),
                        onPressed: () => _toggleComplete(t),
                      ),
                      title: Text(t.title, style: TextStyle(decoration: t.completed ? TextDecoration.lineThrough : null)),
                      subtitle: t.description.isNotEmpty ? Text(t.description) : null,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteTask(t),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
