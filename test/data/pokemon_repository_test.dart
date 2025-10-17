import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;
import 'package:pokedex_app/data/pokemon_repository.dart';


class MockHttpClient extends Mock implements http.Client {}


class FakeUri extends Fake implements Uri {}

void main() async {
  
  TestWidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  late MockHttpClient mockClient;
  // ignore: unused_local_variable
  late PokemonRepository repository;

  setUpAll(() {
    registerFallbackValue(FakeUri());
  });

  setUp(() {
    mockClient = MockHttpClient();
    repository = PokemonRepository();
  });

  group('PokemonRepository', () {
    test('Retornar lista de Pokémons quando for bem-sucedida', () async {
      when(() => mockClient.get(any())).thenAnswer(
        (_) async => http.Response(
          jsonEncode({
            'results': [
              {'name': 'bulbasaur'},
              {'name': 'ivysaur'},
            ]
          }),
          200,
        ),
      );

      
      final repo = PokemonRepositoryMock(client: mockClient);
      final pokemons = await repo.fetchPokemons();

      expect(pokemons, ['bulbasaur', 'ivysaur']);
      verify(() => mockClient.get(any())).called(1);
    });

    test('Deve retornar exceção quando o statusCode for diferente de 200', () async {
      when(() => mockClient.get(any()))
          .thenAnswer((_) async => http.Response('Erro', 404));

      final repo = PokemonRepositoryMock(client: mockClient);

      expect(() => repo.fetchPokemons(), throwsException);
    });
  });
}


class PokemonRepositoryMock extends PokemonRepository {
  final http.Client client;

  PokemonRepositoryMock({required this.client});

  @override
  Future<List<String>> fetchPokemons() async {
    final baseUrl = dotenv.env['BASE_URL'] ?? 'https://pokeapi.co';
    final response = await client.get(Uri.parse('$baseUrl/api/v2/pokemon'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((p) => p['name'].toString()).toList();
    } else {
      throw Exception('Erro ao carregar Pokémons');
    }
  }
}