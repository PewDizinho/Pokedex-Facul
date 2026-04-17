
import '../lib/pokemon.dart';
import '../lib/pokedex.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 4 - Pokedex (CRUD)');
  print('========================================');

  var pokedex = Pokedex();

  // Cadastrando 5 pokemons
  pokedex.adicionarPokemon(Pokemon(numero: 1, nome: 'Bulbasaur', tipo: 'Planta', nivel: 10, hpAtual: 45, hpMaximo: 45));
  pokedex.adicionarPokemon(Pokemon(numero: 4, nome: 'Charmander', tipo: 'Fogo', nivel: 12, hpAtual: 39, hpMaximo: 39));
  pokedex.adicionarPokemon(Pokemon(numero: 7, nome: 'Squirtle', tipo: 'Agua', nivel: 8, hpAtual: 44, hpMaximo: 44));
  pokedex.adicionarPokemon(Pokemon(numero: 25, nome: 'Pikachu', tipo: 'Eletrico', nivel: 15, hpAtual: 35, hpMaximo: 35));
  pokedex.adicionarPokemon(Pokemon(numero: 39, nome: 'Jigglypuff', tipo: 'Normal', nivel: 20, hpAtual: 115, hpMaximo: 115));

  // Tentando adicionar duplicata
  print('\n--- Tentando adicionar duplicata ---');
  pokedex.adicionarPokemon(Pokemon(numero: 25, nome: 'Pikachu', tipo: 'Eletrico', nivel: 15, hpAtual: 35, hpMaximo: 35));

  // Buscando por numero
  print('\n--- Busca por numero ---');
  var encontrado = pokedex.buscarPorNumero(7);
  if (encontrado != null) {
    print('Encontrado:');
    encontrado.exibirFicha();
  }

  var naoEncontrado = pokedex.buscarPorNumero(999);
  print('Busca por #999: ${naoEncontrado == null ? "Nao encontrado" : naoEncontrado.nome}');

  // Removendo pokemon
  print('\n--- Remocao ---');
  pokedex.removerPokemonPorNumero(39); // remove Jigglypuff
  pokedex.removerPokemonPorNumero(999); // nao encontrado

  // Listando todos
  pokedex.listarTodos();
}
