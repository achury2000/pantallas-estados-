import 'package:flutter/material.dart';
import '../EJERCICIOS/punto9_core.dart';

class BibliotecaScreen extends StatefulWidget {
  const BibliotecaScreen({super.key});

  @override
  State<BibliotecaScreen> createState() => _BibliotecaScreenState();
}

class _BibliotecaScreenState extends State<BibliotecaScreen> {
  final _lib = Library();
  final _titleController = TextEditingController();
  final _isbnController = TextEditingController();
  final _memberNameController = TextEditingController();
  final _memberIdController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _isbnController.dispose();
    _memberNameController.dispose();
    _memberIdController.dispose();
    super.dispose();
  }

  void _addBook() {
    final t = _titleController.text.trim();
    final i = _isbnController.text.trim();
    if (t.isEmpty || i.isEmpty) return;
    setState(() {
      _lib.addBook(Book(title: t, isbn: i));
      _titleController.clear();
      _isbnController.clear();
    });
  }

  void _addMember() {
    final n = _memberNameController.text.trim();
    final id = int.tryParse(_memberIdController.text) ?? 0;
    if (n.isEmpty || id <= 0) return;
    setState(() {
      _lib.addMember(Member(name: n, id: id));
      _memberNameController.clear();
      _memberIdController.clear();
    });
  }

  void _borrow(String isbn, int memberId) {
    final ok = _lib.borrowBook(isbn, memberId);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'Préstamo exitoso' : 'No se pudo prestar')));
    setState(() {});
  }

  void _return(String isbn, int memberId) {
    final ok = _lib.returnBook(isbn, memberId);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'Devolución exitosa' : 'No se pudo devolver')));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final available = _lib.availableTitles;
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca'), backgroundColor: Colors.blueGrey),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.menu_book, size: 80, color: Colors.blueGrey),
          const SizedBox(height: 8),
          Card(child: Padding(padding: const EdgeInsets.all(12.0), child: Column(children: [
            const Text('Agregar Libro', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Título', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: _isbnController, decoration: const InputDecoration(labelText: 'ISBN', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _addBook, child: const Text('Agregar Libro')),
          ]))),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(12.0), child: Column(children: [
            const Text('Agregar Miembro', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(controller: _memberNameController, decoration: const InputDecoration(labelText: 'Nombre', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: _memberIdController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'ID', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _addMember, child: const Text('Agregar Miembro')),
          ]))),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(12.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Libros disponibles', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (available.isEmpty) const Text('No hay libros disponibles') else for (var t in available) ListTile(title: Text(t)),
          ]))),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(12.0), child: Column(children: [
            const Text('Operaciones', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            // Simple borrow/return UI
            Row(children: [
              Expanded(child: TextField(decoration: const InputDecoration(labelText: 'ISBN', border: OutlineInputBorder()), controller: TextEditingController())),
            ]),
            const SizedBox(height: 6),
            // For simplicity, the borrow/return actions will be demonstrated via dialog
            ElevatedButton(onPressed: () async {
              final res = await showDialog<Map<String, dynamic>>(context: context, builder: (_) {
                final isbnCtl = TextEditingController();
                final idCtl = TextEditingController();
                return AlertDialog(title: const Text('Prestar libro'), content: Column(mainAxisSize: MainAxisSize.min, children: [
                  TextField(controller: isbnCtl, decoration: const InputDecoration(labelText: 'ISBN')),
                  TextField(controller: idCtl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'ID Miembro')),
                ]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')), TextButton(onPressed: () => Navigator.pop(context, {'isbn': isbnCtl.text, 'id': int.tryParse(idCtl.text) ?? 0}), child: const Text('Prestar'))]);
              });
              if (res != null) _borrow(res['isbn'] as String, res['id'] as int);
            }, child: const Text('Prestar libro')),
            ElevatedButton(onPressed: () async {
              final res = await showDialog<Map<String, dynamic>>(context: context, builder: (_) {
                final isbnCtl = TextEditingController();
                final idCtl = TextEditingController();
                return AlertDialog(title: const Text('Devolver libro'), content: Column(mainAxisSize: MainAxisSize.min, children: [
                  TextField(controller: isbnCtl, decoration: const InputDecoration(labelText: 'ISBN')),
                  TextField(controller: idCtl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'ID Miembro')),
                ]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')), TextButton(onPressed: () => Navigator.pop(context, {'isbn': isbnCtl.text, 'id': int.tryParse(idCtl.text) ?? 0}), child: const Text('Devolver'))]);
              });
              if (res != null) _return(res['isbn'] as String, res['id'] as int);
            }, child: const Text('Devolver libro')),
          ]))),
        ]),
      ),
    );
  }
}
