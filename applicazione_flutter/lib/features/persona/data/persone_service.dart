import 'dart:convert';
import 'package:http/http.dart' as http;

class PersoneService {
  static const String baseUrl = 'http://localhost:8080/api/persone';

  /// 🔹 Recupera tutte le persone
  static Future<List<Map<String, dynamic>>> getPersone(String token) async {
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Errore nel caricamento persone');
    }

    final List decoded = jsonDecode(response.body);
    return List<Map<String, dynamic>>.from(decoded);
  }

  /// 🔹 Crea una nuova persona
  static Future<void> creaPersona({
    required String token,
    required String nome,
    required String ruolo,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'nome': nome, 'ruolo': ruolo}),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Errore creazione persona');
    }
  }
}
