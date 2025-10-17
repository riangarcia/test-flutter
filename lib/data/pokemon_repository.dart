import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class PokemonRepository {
  final _baseUrl = '${dotenv.env['BASE_URL']}/api/v2/pokemon';

  Future<List<String>> fetchPokemons() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((p) => p['name'].toString()).toList();
    } else {
      throw Exception('Erro ao carregar Pokémons');
    }
  }
}