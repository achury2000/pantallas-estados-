// ignore_for_file: avoid_print
/// Genera una secuencia de números de Fibonacci usando un Stream (async*).
///
/// La secuencia comienza con 0, 1, 1, 2, 3, 5, 8...
/// [limit] es la cantidad máxima de números de Fibonacci a generar.
Stream<BigInt> generateFibonacci(int limit) async* {
  if (limit <= 0) return;

  BigInt a = BigInt.zero;
  BigInt b = BigInt.one;

  if (limit >= 1) {
    yield a;
  }

  if (limit >= 2) {
    yield b;
  }

  for (int i = 3; i <= limit; i++) {
    BigInt next = a + b;
    a = b;
    b = next;
    yield next;
  }
}

Future<void> demoPunto7() async {
  final count = 15;

  print("Generando los primeros $count números de Fibonacci:");

  try {
    await for (var number in generateFibonacci(count)) {
      print(number);
    }
  } catch (e) {
    print("Ocurrió un error: $e");
  }

  print("\n--- Demostración con un límite diferente (5) ---");
  await for (var number in generateFibonacci(5)) {
    print(number);
  }
}

Future<void> main(List<String> args) async {
  await demoPunto7();
}
