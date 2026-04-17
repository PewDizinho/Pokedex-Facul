
import '../lib/pokemon.dart';
import '../lib/pokedex.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 10 - Funcoes Anonimas');
  print('========================================');

  var pokedex = Pokedex();

  var p1 = Pokemon(numero: 1, nome: 'Bulbasaur', tipo: 'Planta', nivel: 10, hpAtual: 20, hpMaximo: 45, capturado: true);
  var p2 = Pokemon(numero: 4, nome: 'Charmander', tipo: 'Fogo', nivel: 35, hpAtual: 39, hpMaximo: 39, capturado: true);
  var p3 = Pokemon(numero: 7, nome: 'Squirtle', tipo: 'Agua', nivel: 8, hpAtual: 25, hpMaximo: 44);
  var p4 = Pokemon(numero: 25, nome: 'Pikachu', tipo: 'Eletrico', nivel: 25, hpAtual: 35, hpMaximo: 35, capturado: true);
  var p5 = Pokemon(numero: 6, nome: 'Charizard', tipo: 'Fogo', nivel: 50, hpAtual: 10, hpMaximo: 78, capturado: true);

  pokedex.adicionarPokemon(p1);
  pokedex.adicionarPokemon(p2);
  pokedex.adicionarPokemon(p3);
  pokedex.adicionarPokemon(p4);
  pokedex.adicionarPokemon(p5);

  // Favoritando alguns
  p2.favoritar(); // Charmander
  p4.favoritar(); // Pikachu

  // FUNCAO ANONIMA 1: Filtrar pokemons com hpAtual abaixo de 30
  print('\n--- Pokemons com HP abaixo de 30 ---');
  var hpBaixo = pokedex.pokemons.where((p) => p.hpAtual < 30).toList();
  for (var p in hpBaixo) {
    print('  ${p.nome} - HP: ${p.hpAtual}/${p.hpMaximo}');
  }

  // FUNCAO ANONIMA 2: Ordenar por nome em ordem alfabetica
  print('\n--- Pokemons ordenados por nome (A-Z) ---');
  var porNome = List<Pokemon>.from(pokedex.pokemons);
  porNome.sort((a, b) => a.nome.compareTo(b.nome));
  for (var p in porNome) {
    print('  ${p.nome}');
  }

  // FUNCAO ANONIMA 3: Ordenar por nivel decrescente
  print('\n--- Pokemons ordenados por nivel (decrescente) ---');
  var porNivel = List<Pokemon>.from(pokedex.pokemons);
  porNivel.sort((a, b) => b.nivel.compareTo(a.nivel));
  for (var p in porNivel) {
    print('  ${p.nome} - Nivel: ${p.nivel}');
  }

  // FUNCAO ANONIMA 4: Selecionar apenas os favoritos
  print('\n--- Pokemons favoritos ---');
  var favoritos = pokedex.pokemons.where((p) => p.favorito).toList();
  for (var p in favoritos) {
    print('  ${p.nome}');
  }
}
