
import '../lib/pokemon.dart';
import '../lib/pokedex.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 5 - Filtros da Pokedex');
  print('========================================');

  var pokedex = Pokedex();

  var p1 = Pokemon(numero: 1, nome: 'Bulbasaur', tipo: 'Planta', nivel: 10, hpAtual: 45, hpMaximo: 45, capturado: true, proximaEvolucao: 'Ivysaur', nivelEvolucao: 16);
  var p2 = Pokemon(numero: 4, nome: 'Charmander', tipo: 'Fogo', nivel: 16, hpAtual: 39, hpMaximo: 39, capturado: true, proximaEvolucao: 'Charmeleon', nivelEvolucao: 16);
  var p3 = Pokemon(numero: 7, nome: 'Squirtle', tipo: 'Agua', nivel: 8, hpAtual: 44, hpMaximo: 44);
  var p4 = Pokemon(numero: 25, nome: 'Pikachu', tipo: 'Eletrico', nivel: 25, hpAtual: 35, hpMaximo: 35, capturado: true);
  var p5 = Pokemon(numero: 6, nome: 'Charizard', tipo: 'Fogo', nivel: 50, hpAtual: 78, hpMaximo: 78, capturado: true);

  pokedex.adicionarPokemon(p1);
  pokedex.adicionarPokemon(p2);
  pokedex.adicionarPokemon(p3);
  pokedex.adicionarPokemon(p4);
  pokedex.adicionarPokemon(p5);

  // Filtro 1: Capturados
  print('\n--- Pokemons Capturados ---');
  var capturados = pokedex.listarCapturados();
  for (var p in capturados) {
    print('  ${p.nome} (#${p.numero})');
  }

  // Filtro 2: Por tipo (case-insensitive)
  print('\n--- Pokemons do tipo Fogo ---');
  var fogo = pokedex.listarPorTipo('fogo'); // minusculo para testar case-insensitive
  for (var p in fogo) {
    print('  ${p.nome} (#${p.numero})');
  }

  // Filtro 3: Acima do nivel 15
  print('\n--- Pokemons acima do nivel 15 ---');
  var fortes = pokedex.listarAcimaDoNivel(15);
  for (var p in fortes) {
    print('  ${p.nome} (#${p.numero}) - Nivel ${p.nivel}');
  }

  // Filtro 4: Que podem evoluir
  print('\n--- Pokemons que podem evoluir ---');
  var evoluiveis = pokedex.listarQuePodemEvoluir();
  for (var p in evoluiveis) {
    print('  ${p.nome} (#${p.numero}) -> ${p.proximaEvolucao} (nivel ${p.nivel} >= ${p.nivelEvolucao})');
  }
}
