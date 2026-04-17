
import '../lib/pokemon_tipos.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 6 - Heranca');
  print('========================================');

  // Criando 1 objeto de cada subclasse
  var charizard = PokemonFogo(
    numero: 6,
    nome: 'Charizard',
    nivel: 50,
    hpAtual: 78,
    hpMaximo: 78,
    capturado: true,
  );

  var blastoise = PokemonAgua(
    numero: 9,
    nome: 'Blastoise',
    nivel: 45,
    hpAtual: 79,
    hpMaximo: 79,
    capturado: true,
  );

  var raichu = PokemonEletrico(
    numero: 26,
    nome: 'Raichu',
    nivel: 40,
    hpAtual: 60,
    hpMaximo: 60,
    capturado: true,
  );

  // Exibindo fichas — cada subclasse mostra sua categoria e ataque base
  charizard.exibirFicha();
  print('');
  blastoise.exibirFicha();
  print('');
  raichu.exibirFicha();

  // Demonstrando que o calcularAtaqueBase() retorna valores diferentes
  print('\n--- Comparacao de Ataque Base ---');
  print('Charizard (Fogo, nivel ${charizard.nivel}): ${charizard.calcularAtaqueBase()} (nivel * 3)');
  print('Blastoise (Agua, nivel ${blastoise.nivel}): ${blastoise.calcularAtaqueBase()} (nivel * 2 + 10)');
  print('Raichu (Eletrico, nivel ${raichu.nivel}): ${raichu.calcularAtaqueBase()} (nivel * 2 + 15)');
}
