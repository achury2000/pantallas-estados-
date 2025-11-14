import 'package:flutter/material.dart';
import '../EJERCICIOS/punto8_core.dart';

class OopScreen extends StatefulWidget {
  const OopScreen({super.key});

  @override
  State<OopScreen> createState() => _OopScreenState();
}

class _OopScreenState extends State<OopScreen> {
  final _nameController = TextEditingController();
  final _extraController = TextEditingController();
  final _classroom = Classroom();
  String _role = 'student';

  @override
  void dispose() {
    _nameController.dispose();
    _extraController.dispose();
    super.dispose();
  }

  void _add() {
    final name = _nameController.text.trim();
    final extra = _extraController.text.trim();
    if (name.isEmpty) return;
    setState(() {
      if (_role == 'student') {
        final id = DateTime.now().millisecondsSinceEpoch.remainder(100000);
        _classroom.addMember(Student(name: name, studentId: id));
      } else {
        _classroom.addMember(Teacher(name: name, subject: extra.isEmpty ? 'General' : extra));
      }
      _nameController.clear();
      _extraController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('POO - Aula'), backgroundColor: Colors.brown),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.people, size: 80, color: Colors.brown),
          const SizedBox(height: 12),
          TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Nombre', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _role,
                items: const [
                  DropdownMenuItem(value: 'student', child: Text('Estudiante')),
                  DropdownMenuItem(value: 'teacher', child: Text('Profesor')),
                ],
                onChanged: (v) => setState(() => _role = v ?? 'student'),
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(controller: _extraController, decoration: InputDecoration(labelText: _role == 'student' ? 'ID (opcional)' : 'Asignatura', border: const OutlineInputBorder())),
            ),
          ]),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _add, style: ElevatedButton.styleFrom(backgroundColor: Colors.brown), child: const Padding(padding: EdgeInsets.symmetric(vertical: 12.0), child: Text('Agregar'))),
          const SizedBox(height: 16),
          Card(elevation: 3, child: Padding(padding: const EdgeInsets.all(12.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Miembros', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            for (var m in _classroom.members)
              ListTile(
                leading: Icon(m is Teacher ? Icons.school : Icons.person),
                title: Text(m.name),
                subtitle: Text(m.getRole()),
              ),
          ]))),
        ]),
      ),
    );
  }
}
