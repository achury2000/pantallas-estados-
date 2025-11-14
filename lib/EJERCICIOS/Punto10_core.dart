// ignore_for_file: avoid_print
import 'dart:async';

Future<Map<String, dynamic>> fetchProfile(String tag) async {
  await Future.delayed(Duration(seconds: 1));
  return {'gamertag': tag, 'rank': 'Major'};
}

Future<void> fetchFailing() async {
  await Future.delayed(Duration(milliseconds: 500));
  throw Exception('Error 404');
}

Future<void> demoPunto10() async {
  const tag = 'Chief117';

  try {
    print('1. Solicitando perfil...');
    final profile = await fetchProfile(tag);
    print('Perfil de ${profile['gamertag']} obtenido.');
  } catch (e) {
    print('Error Inesperado: $e');
  }

  try {
    print('\n2. Provocando error...');
    await fetchFailing();
  } catch (e) {
    print('Error Capturado: $e');
  }
}

Future<void> main(List<String> args) async {
  await demoPunto10();
}
