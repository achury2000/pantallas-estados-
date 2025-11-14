import 'package:flutter/material.dart';
import '../EJERCICIOS/Punto7_core.dart';

class FibonacciScreen extends StatefulWidget {
  const FibonacciScreen({super.key});

  @override
  State<FibonacciScreen> createState() => _FibonacciScreenState();
}

class _FibonacciScreenState extends State<FibonacciScreen> {
  final _countController = TextEditingController(text: '10');
  List<String> _values = [];
  bool _loading = false;

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  Future<void> _generate() async {
    final count = int.tryParse(_countController.text) ?? 0;
    if (count <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ingrese un número válido')));
      return;
    }

    setState(() {
      _loading = true;
      _values = [];
    });

    await for (var n in generateFibonacci(count)) {
      setState(() {
        _values.add(n.toString());
      });
      // small delay to animate
      await Future.delayed(const Duration(milliseconds: 30));
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fibonacci (Stream)'), backgroundColor: Colors.tealAccent[700]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.functions, size: 80, color: Colors.teal),
          const SizedBox(height: 16),
          TextField(
            controller: _countController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Cantidad de números', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _loading ? null : _generate,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 12.0), child: Text(_loading ? 'Generando...' : 'Generar')),
          ),
          const SizedBox(height: 16),
          if (_values.isEmpty && !_loading)
            const Center(child: Text('Pulse Generar para ver la secuencia'))
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _values.map((v) => Chip(label: Text(v))).toList(),
            ),
        ]),
      ),
    );
  }
}
