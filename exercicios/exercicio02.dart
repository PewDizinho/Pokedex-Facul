
import '../lib/pokemon.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 2 - Encapsulamento');
  print('========================================');

  var bulbasaur = Pokemon(
    numero: 1,
    nome: 'Bulbasaur',
    tipo: 'Planta',
    nivel: 5,
    hpAtual: 45,
    hpMaximo: 45,
  );

  var pidgey = Pokemon(
    numero: 16,
    nome: 'Pidgey',
    tipo: 'Normal',
    nivel: 95,
    hpAtual: 40,
    hpMaximo: 40,
  );

  // Testando subirNivel
  print('\n--- Teste subirNivel ---');
  bulbasaur.subirNivel(3); // nivel 5 -> 8
  pidgey.subirNivel(10);   // nivel 95 -> 100 (limitado a 100)
  bulbasaur.subirNivel(-5); // rejeitado: valor negativo

  // Testando receberDano
  print('\n--- Teste receberDano ---');
  bulbasaur.receberDano(20); // HP 45 -> 25
  pidgey.receberDano(50);    // HP 40 -> 0 (nao fica negativo)
  bulbasaur.receberDano(-10); // rejeitado: valor negativo

  // Testando curar
  print('\n--- Teste curar ---');
  bulbasaur.curar(10);  // HP 25 -> 35
  pidgey.curar(100);    // HP 0 -> 40 (limitado ao maximo)
  bulbasaur.curar(-5);  // rejeitado: valor negativo

  // Exibindo fichas finais
  print('\n--- Fichas finais ---');
  bulbasaur.exibirFicha();
  pidgey.exibirFicha();
}
