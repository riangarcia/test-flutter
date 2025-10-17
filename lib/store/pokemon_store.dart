import 'package:mobx/mobx.dart';
import '../data/pokemon_repository.dart';

part 'pokemon_store.g.dart';

// ignore: library_private_types_in_public_api
class PokemonStore = _PokemonStoreBase with _$PokemonStore;

abstract class _PokemonStoreBase with Store {
  final PokemonRepository repository;

  _PokemonStoreBase(this.repository);

  @observable
  ObservableList<String> pokemons = ObservableList<String>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> loadPokemons() async {
    try {
      isLoading = true;
      errorMessage = null;
      final result = await repository.fetchPokemons();
      pokemons
        ..clear()
        ..addAll(result);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }
}