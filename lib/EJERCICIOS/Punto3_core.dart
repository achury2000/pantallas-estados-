/// Archivo renombrado a minúsculas para cumplir con las reglas de estilo
/// de Dart (`lower_case_with_underscores`).
///
/// Si este archivo debería contener lógica (ej. funciones o clases para el
/// ejercicio 3), añádela aquí. Por ahora contiene sólo esta nota para evitar
/// avisos del analizador sobre el nombre del archivo.

// Puedes reemplazar este comentario con la implementación requerida.

/// Representa una tarea individual con su estado.
class Task {
  String title;
  String description;
  bool completed;

  Task({required this.title, this.description = '', this.completed = false});

  @override
  String toString() {
    return '${completed ? '[X]' : '[ ]'} $title: $description';
  }
}

class TodoList {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  void addTask(Task task) {
    _tasks.add(task);
  }

  bool completeTask(String title) {
    try {
      final task = _tasks.firstWhere((t) => t.title == title);
      task.completed = true;
      return true;
    } catch (e) {
      return false;
    }
  }

  bool deleteTask(String title) {
    final initialLength = _tasks.length;
    _tasks.removeWhere((task) => task.title == title);
    return _tasks.length < initialLength;
  }

  List<Task> filterTasks(bool isCompleted) {
    return _tasks.where((task) => task.completed == isCompleted).toList();
  }
}

void main() {
  final todoList = TodoList();

  print("--- 📝 Agregando Tareas ---");
  todoList.addTask(Task(title: "Hacer ejercicio", description: "30 minutos de cardio"));
  todoList.addTask(Task(title: "Comprar víveres"));
  todoList.addTask(Task(title: "Pagar facturas", completed: true));

  print("Tareas actuales (${todoList.tasks.length}):");
  todoList.tasks.forEach(print);

  print("\n--- ✅ Completando Tarea ---");
  bool completada = todoList.completeTask("Comprar víveres");
  print("Tarea 'Comprar víveres' marcada como completada: $completada");

  print("\n--- 🔍 Filtrando Tareas Pendientes ---");
  final pendientes = todoList.filterTasks(false);
  pendientes.forEach(print);

  print("\n--- 🗑️ Eliminando Tarea ---");
  bool eliminada = todoList.deleteTask("Hacer ejercicio");
  print("Tarea 'Hacer ejercicio' eliminada: $eliminada");

  print("\n--- Lista Final ---");
  todoList.tasks.forEach(print);
}
