
import '../lib/pokemon.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 3 - Evolucao');
  print('========================================');

  // Pokemon que PODE evoluir (nivel suficiente)
  var charmander = Pokemon(
    numero: 4,
    nome: 'Charmander',
    tipo: 'Fogo',
    nivel: 16,
    hpAtual: 39,
    hpMaximo: 39,
    proximaEvolucao: 'Charmeleon',
    nivelEvolucao: 16,
  );

  // Pokemon que AINDA NAO pode evoluir (nivel insuficiente)
  var bulbasaur = Pokemon(
    numero: 1,
    nome: 'Bulbasaur',
    tipo: 'Planta',
    nivel: 10,
    hpAtual: 45,
    hpMaximo: 45,
    proximaEvolucao: 'Ivysaur',
    nivelEvolucao: 16,
  );

  print('\n--- Tentando evoluir Charmander (nivel 16, precisa 16) ---');
  charmander.evoluir(); // Deve evoluir para Charmeleon
  charmander.exibirFicha();

  print('\n--- Tentando evoluir Charmeleon novamente ---');
  charmander.evoluir(); // Nao pode: proximaEvolucao agora e null

  print('\n--- Tentando evoluir Bulbasaur (nivel 10, precisa 16) ---');
  bulbasaur.evoluir(); // Nao pode: nivel insuficiente
  bulbasaur.exibirFicha();
}
