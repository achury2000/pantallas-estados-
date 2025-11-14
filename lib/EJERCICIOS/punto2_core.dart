/// Valida si la contraseña cumple con los criterios de seguridad.
/// Criterios:
/// 1. Mínimo 8 caracteres de longitud.
/// 2. Al menos una letra mayúscula (A-Z).
/// 3. Al menos una letra minúscula (a-z).
/// 4. Al menos un número (0-9).
/// 5. Al menos un carácter especial (ej. !@#\$%^&*()-_+=).
bool validarContrasena(String contrasena) {
  final RegExp contrasenaRegExp = RegExp(
    r'^(?=.*[A-Z])'
    r'(?=.*[a-z])'
    r'(?=.*\d)'
    r'(?=.*[\W_])'
    r'.{8,}'
    r'$',
  );

  return contrasenaRegExp.hasMatch(contrasena);
}

void demoPunto2() {
  final pruebas = {
    'Contrasena123!': 'válida',
    'Cort1!': 'inválida (corta)',
    'contrasena123!': 'inválida (sin mayúscula)',
    'Contrasena123': 'inválida (sin especial)',
  };

  for (final entry in pruebas.entries) {
    final esValida = validarContrasena(entry.key);
    print("'${entry.key}' es ${esValida ? 'válida' : 'inválida'} (esperado: ${entry.value})");
  }
}

void main(List<String> args) {
  demoPunto2();
}
