import 'package:flutter/material.dart';
import '../EJERCICIOS/Punto10_core.dart';

class AsyncDemoScreen extends StatefulWidget {
  const AsyncDemoScreen({super.key});

  @override
  State<AsyncDemoScreen> createState() => _AsyncDemoScreenState();
}

class _AsyncDemoScreenState extends State<AsyncDemoScreen> {
  String _output = '';
  bool _loading = false;

  Future<void> _runSuccess() async {
    setState(() {
      _loading = true;
      _output = 'Solicitando perfil...';
    });
    try {
      final profile = await fetchProfile('PlayerOne');
      setState(() => _output = 'Perfil recibido: ${profile['gamertag']} (rank: ${profile['rank']})');
    } catch (e) {
      setState(() => _output = 'Error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _runFail() async {
    setState(() {
      _loading = true;
      _output = 'Provocando error...';
    });
    try {
      await fetchFailing();
      setState(() => _output = 'La llamada tuvo éxito (inesperado)');
    } catch (e) {
      setState(() => _output = 'Error capturado: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Async / Await Demo'), backgroundColor: Colors.purple),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.cloud_download, size: 80, color: Colors.purple),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _loading ? null : _runSuccess, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text('Obtener perfil (éxito)')),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _loading ? null : _runFail, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Provocar error')),
          const SizedBox(height: 16),
          if (_loading) const LinearProgressIndicator(),
          const SizedBox(height: 12),
          Card(elevation: 4, child: Padding(padding: const EdgeInsets.all(12.0), child: Text(_output.isEmpty ? 'Salida aparecerá aquí' : _output))),
        ]),
      ),
    );
  }
}
