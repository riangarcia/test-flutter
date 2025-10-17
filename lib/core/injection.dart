import 'package:get_it/get_it.dart';
import '../data/pokemon_repository.dart';
import '../store/pokemon_store.dart';

final getIt = GetIt.instance;

void setupInjection() {
  getIt.registerLazySingleton<PokemonRepository>(() => PokemonRepository());
  getIt.registerFactory<PokemonStore>(() => PokemonStore(getIt()));
}