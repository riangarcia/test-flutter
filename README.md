# pokedex_app

Este projeto é um aplicativo mobile desnvolvido em Flutter que consome a PokeAPI, com o objetivo de listar pokemons.

## Decisões técnicas e arquiteturais

-**Separação por responsabilidades**: A arquitetura foi desenvolvida por camadas, seguindo os principios de Clean Architecture:
  -  Data - responsavel por acessar dados externos, PokeAPI e converte-los. 
  -  Store - responsavel pelo gerenciamento de estado reativo com o Mobx.
  -  UI - responsavel pela inteface visual e integração com o usuario.
  -  Core - responsavel por conter classes utilitarias, constantes, configurações globais e pela injeção de dependências, utilizando o Get_it.

## Stacks utilizadas

*Flutter*(SDK 3.0+).
*Mobx* - gerenciamento de estado.
*Flutter Dotenv* - variáveis de ambiente.
*HTTP* - consumo de API.
*Mocktail e Flutter Test* - testes unitários.

## Configuração do ambiente

**Instale o Flutter**
https://docs.flutter.dev/get-started/install

**Clone este projeto**
git clone https://github.com/seu-usuario/pokedex_app.git
cd pokedex_app

**Instale as dependências**
flutter pub get

**Configure o arquivo .env**
BASE_URL=https://pokeapi.co

**Gere o código do Mobx**
flutter pub run build_runner build --delete-conflicting-outputs

## Testes 
*os testes se encontram em test/data/ e validam os casos de sucessos e erros* 

**Rodar todos os Testes**
flutter test

**Rodar teste específico**
flutter test test/data/pokemon_repository_test.dart
flutter test test/data/pokemon_repository_error_test.dart