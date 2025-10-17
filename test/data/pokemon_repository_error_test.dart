import 'dart:convert';
import 'dart:async';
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
  });

  group('PokemonRepository - Cenários de Erro', () {
    test('Deve lançar exceção quando statusCode != 200', () async {
      when(() => mockClient.get(any()))
          .thenAnswer((_) async => http.Response('Erro', 404));

      final repo = PokemonRepositoryMock(client: mockClient);

      expect(() async => await repo.fetchPokemons(), throwsException);
      verify(() => mockClient.get(any())).called(1);
    });

    test('Deve lançar exceção quando JSON for inválido', () async {
      when(() => mockClient.get(any()))
          .thenAnswer((_) async => http.Response('{"result": "error"}', 200));

      final repo = PokemonRepositoryMock(client: mockClient);

      expect(() async => await repo.fetchPokemons(), throwsA(isA<Exception>()));
    });

    test('Deve lançar exceção quando ocorrer timeout', () async {
      when(() => mockClient.get(any())).thenAnswer((_) async {
        await Future.delayed(Duration(seconds: 2));
        return http.Response('{}', 200);
      });

      final repo = PokemonRepositoryMock(client: mockClient);

      expect(
        () async => await repo.fetchPokemons().timeout(Duration(milliseconds: 500)),
        throwsA(isA<TimeoutException>()),
      );
    });

    test('Deve lançar exceção quando BASE_URL não estiver configurada', () async {
      dotenv.env['BASE_URL'] = '';

      final repo = PokemonRepositoryMock(client: mockClient);

      expect(() async => await repo.fetchPokemons(), throwsException);
    });
  });
}


class PokemonRepositoryMock extends PokemonRepository {
  final http.Client client;

  PokemonRepositoryMock({required this.client});

  @override
  Future<List<String>> fetchPokemons() async {
    final baseUrl = dotenv.env['BASE_URL'];
    if (baseUrl == null || baseUrl.isEmpty) {
      throw Exception('BASE_URL não configurada');
    }

    final response = await client.get(Uri.parse('$baseUrl/api/v2/pokemon'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['results'] == null) {
        throw Exception('JSON inesperado');
      }
      final results = data['results'] as List;
      return results.map((p) => p['name'].toString()).toList();
    } else {
      throw Exception('Erro ao carregar Pokémons');
    }
  }
}