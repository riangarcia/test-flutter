import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../core/injection.dart';
import '../store/pokemon_store.dart';

class PokemonListPage extends StatelessWidget {
  final PokemonStore store = getIt<PokemonStore>();

  PokemonListPage({super.key});

  @override
  Widget build(BuildContext context) {
    store.loadPokemons();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Observer(
        builder: (_) {
          if (store.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (store.errorMessage != null) {
            return Center(child: Text('Erro: ${store.errorMessage}'));
          }

          return ListView.builder(
            itemCount: store.pokemons.length,
            itemBuilder: (context, index) {
              final pokemon = store.pokemons[index];
              return ListTile(
                leading: Text(
                  '#${index + 1}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                title: Text(pokemon.toUpperCase()),
                //trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              );
            },
          );
        },
      ),
    );
  }
}