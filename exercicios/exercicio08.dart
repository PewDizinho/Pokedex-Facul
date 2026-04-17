
import '../lib/pokemon_tipos.dart';
import '../lib/habilidade.dart';
import '../lib/batalha.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 8 - Polimorfismo (Batalha)');
  print('========================================');

  var pikachu = PokemonEletrico(
    numero: 25,
    nome: 'Pikachu',
    nivel: 25,
    hpAtual: 60,
    hpMaximo: 60,
    energia: 100,
  );

  var charizard = PokemonFogo(
    numero: 6,
    nome: 'Charizard',
    nivel: 30,
    hpAtual: 80,
    hpMaximo: 80,
    energia: 100,
  );

  var blastoise = PokemonAgua(
    numero: 9,
    nome: 'Blastoise',
    nivel: 28,
    hpAtual: 79,
    hpMaximo: 79,
    energia: 100,
  );

  var choque = ChoqueDoTrovao();
  var lancaChamas = LancaChamas();
  var jato = JatoDAgua();

  // POLIMORFISMO: a mesma funcao executarTurno recebe habilidades diferentes,
  // e o metodo usar() correto e chamado automaticamente.
  print('\n=== BATALHA: Pikachu vs Charizard ===');

  // Turno 1: Pikachu ataca Charizard
  executarTurno(pikachu, charizard, choque);

  // Turno 2: Charizard contra-ataca
  executarTurno(charizard, pikachu, lancaChamas);

  // Turno 3: Blastoise entra na batalha
  executarTurno(blastoise, charizard, jato);

  print('\n=== RESULTADO FINAL ===');
  print('Pikachu: HP ${pikachu.hpAtual}/${pikachu.hpMaximo}');
  print('Charizard: HP ${charizard.hpAtual}/${charizard.hpMaximo}');
  print('Blastoise: HP ${blastoise.hpAtual}/${blastoise.hpMaximo}');
}
