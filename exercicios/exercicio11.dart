
import '../lib/pokemon.dart';
import '../lib/pokedex.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 11 - Estatisticas');
  print('========================================');

  var pokedex = Pokedex();

  pokedex.adicionarPokemon(Pokemon(numero: 1, nome: 'Bulbasaur', tipo: 'Planta', nivel: 10, hpAtual: 45, hpMaximo: 45, capturado: true));
  pokedex.adicionarPokemon(Pokemon(numero: 4, nome: 'Charmander', tipo: 'Fogo', nivel: 12, hpAtual: 39, hpMaximo: 39));
  pokedex.adicionarPokemon(Pokemon(numero: 6, nome: 'Charizard', tipo: 'Fogo', nivel: 50, hpAtual: 78, hpMaximo: 78, capturado: true));
  pokedex.adicionarPokemon(Pokemon(numero: 7, nome: 'Squirtle', tipo: 'Agua', nivel: 8, hpAtual: 44, hpMaximo: 44));
  pokedex.adicionarPokemon(Pokemon(numero: 25, nome: 'Pikachu', tipo: 'Eletrico', nivel: 25, hpAtual: 35, hpMaximo: 35, capturado: true));

  print('\n--- Estatisticas da Pokedex ---');
  print('Total de Pokemons: ${pokedex.totalPokemons()}');

  print('\nQuantidade por Tipo:');
  var porTipo = pokedex.quantidadePorTipo();
  porTipo.forEach((tipo, qtd) {
    print('  $tipo: $qtd');
  });

  print('\nMedia de Nivel: ${pokedex.mediaDeNivel().toStringAsFixed(1)}');
  print('Percentual Capturados: ${pokedex.percentualCapturados().toStringAsFixed(1)}%');

  // Testando com Pokedex vazia
  print('\n--- Estatisticas com Pokedex vazia ---');
  var pokedexVazia = Pokedex();
  print('Total: ${pokedexVazia.totalPokemons()}');
  print('Media de Nivel: ${pokedexVazia.mediaDeNivel()}');
  print('Percentual Capturados: ${pokedexVazia.percentualCapturados()}%');
}
