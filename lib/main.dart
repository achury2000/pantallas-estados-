import 'package:flutter/material.dart';
import 'scaffolds/imc_screen.dart';
import 'scaffolds/password_screen.dart';
import 'scaffolds/temperatura_screen.dart';
import 'scaffolds/analizador_texto_screen.dart';
import 'scaffolds/carrito_compras_screen.dart';
import 'scaffolds/todo_screen.dart';
import 'scaffolds/fibonacci_screen.dart';
import 'scaffolds/oop_screen.dart';
import 'scaffolds/biblioteca_screen.dart';
import 'scaffolds/async_demo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Ejercicios',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.deepPurple,
            side: const BorderSide(color: Colors.deepPurple),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.deepPurple),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Ejercicios'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Selecciona un ejercicio para comenzar',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.95,
                    children: [
                      _buildExerciseCard(
                        context,
                        'Calculadora IMC',
                        'Calcula tu índice de masa corporal',
                        Icons.monitor_weight,
                        Colors.blue,
                        const IMCScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Validador de Contraseñas',
                        'Verifica la seguridad de tu contraseña',
                        Icons.lock,
                        Colors.deepPurple,
                        const ValidadorPasswordScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Conversor de Temperatura',
                        'Convierte entre °C, °F y K',
                        Icons.thermostat,
                        Colors.orange,
                        const TemperaturaScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Analizador de Texto',
                        'Obtén estadísticas de tu texto',
                        Icons.text_fields,
                        Colors.teal,
                        const AnalizadorTextoScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Carrito de Compras',
                        'Gestiona tus productos y precios',
                        Icons.shopping_cart,
                        Colors.green,
                        const CarritoComprasScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Gestor de Tareas',
                        'Añade, completa y elimina tareas',
                        Icons.task,
                        Colors.indigo,
                        const TodoScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Fibonacci',
                        'Genera la secuencia de Fibonacci',
                        Icons.functions,
                        Colors.teal,
                        const FibonacciScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'POO - Aula',
                        'Demuestra clases y herencia',
                        Icons.people,
                        Colors.brown,
                        const OopScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Biblioteca',
                        'Gestión simple de préstamos',
                        Icons.menu_book,
                        Colors.blueGrey,
                        const BibliotecaScreen(),
                      ),
                      _buildExerciseCard(
                        context,
                        'Async / Await',
                        'Demostración de operaciones asíncronas',
                        Icons.cloud_download,
                        Colors.purple,
                        const AsyncDemoScreen(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget screen,
  ) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.7), color],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Flexible(
                child: Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
