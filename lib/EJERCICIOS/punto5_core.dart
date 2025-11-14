// ignore_for_file: avoid_print
/// Analiza una cadena de texto y retorna un mapa con varias estadísticas.
Map<String, dynamic> analizarTexto(String texto) {
  int numCaracteres = texto.length;
  int numVocales = 0;
  int numConsonantes = 0;
  String palabraMasLarga = "";

  String textoLimpio = texto.toLowerCase().replaceAll(RegExp(r'[^\w\s]', unicode: true), '');

  final palabras = textoLimpio.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();

  int numPalabras = palabras.length;

  final regexVocales = RegExp(r'[aeiouáéíóúü]');
  final regexConsonantes = RegExp(r'[bcdfghjklmnñpqrstvwxyz]');

  for (var palabra in palabras) {
    if (palabra.length > palabraMasLarga.length) {
      palabraMasLarga = palabra;
    }

    for (int i = 0; i < palabra.length; i++) {
      String char = palabra[i];
      if (regexVocales.hasMatch(char)) {
        numVocales++;
      } else if (regexConsonantes.hasMatch(char)) {
        numConsonantes++;
      }
    }
  }

  return {
    'numero_palabras': numPalabras,
    'numero_caracteres_totales': numCaracteres,
    'numero_vocales': numVocales,
    'numero_consonantes': numConsonantes,
    'palabra_mas_larga': palabraMasLarga,
  };
}

void main(List<String> args) {
  String miTexto = "¡Hola Mundo! Este es un ejemplo de análisis de texto en Dart, utilizando la programación.";

  final estadisticas = analizarTexto(miTexto);

  print("Texto Analizado: \"$miTexto\"");
  print("\n--- Estadísticas ---");
  print("Número de Palabras: ${estadisticas['numero_palabras']}");
  print("Caracteres (incl. espacios y puntuación): ${estadisticas['numero_caracteres_totales']}");
  print("Vocales (a, e, i, o, u, acentuadas, etc.): ${estadisticas['numero_vocales']}");
  print("Consonantes: ${estadisticas['numero_consonantes']}");
  print("Palabra Más Larga: '${estadisticas['palabra_mas_larga']}' (Longitud: ${estadisticas['palabra_mas_larga'].length})");
}
