import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/data/pokemon_repository.dart';
import 'package:pokedex_app/store/pokemon_store.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late PokemonStore store;
  late MockPokemonRepository repository;

  setUp(() {
    repository = MockPokemonRepository();
    store = PokemonStore(repository);
  });

  test('Deve carregar a lista de pokemons com sucesso', () async {
    when(() => repository.fetchPokemons())
        .thenAnswer((_) async => ['bulbasaur', 'ivysaur']);

    await store.loadPokemons();

    expect(store.isLoading, false);
    expect(store.errorMessage, isNull);
    expect(store.pokemons.length, 2);
    expect(store.pokemons.first, 'bulbasaur');
  });

  test('Deve setar erro se o repositório retornar exceção', () async {
    when(() => repository.fetchPokemons())
        .thenThrow(Exception('Falha na API'));

    await store.loadPokemons();

    expect(store.isLoading, false);
    expect(store.errorMessage, contains('Falha na API'));
    expect(store.pokemons.isEmpty, true);
  });
}