
import '../lib/pokemon.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 1 - Cadastro Basico');
  print('========================================');

  // Instanciando 3 objetos da classe Pokemon
  var pikachu = Pokemon(
    numero: 25,
    nome: 'Pikachu',
    tipo: 'Eletrico',
    nivel: 15,
    hpAtual: 35,
    hpMaximo: 35,
  );

  var charmander = Pokemon(
    numero: 4,
    nome: 'Charmander',
    tipo: 'Fogo',
    nivel: 10,
    hpAtual: 39,
    hpMaximo: 39,
  );

  var squirtle = Pokemon(
    numero: 7,
    nome: 'Squirtle',
    tipo: 'Agua',
    nivel: 8,
    hpAtual: 44,
    hpMaximo: 44,
  );

  // Exibindo a ficha de cada pokemon
  pikachu.exibirFicha();
  charmander.exibirFicha();
  squirtle.exibirFicha();
}
