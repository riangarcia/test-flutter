import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pokedex_app/core/injection.dart';
import 'package:pokedex_app/ui/pokemon_list.dart';
//import 'core/injection.dart';
//import 'ui/pokemon_list_page.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  setupInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      //theme: ThemeData.dark(),
      home: PokemonListPage(),
    );
  }
}