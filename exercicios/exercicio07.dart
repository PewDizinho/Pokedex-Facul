
import '../lib/pokemon_tipos.dart';
import '../lib/habilidade.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 7 - Habilidades (Abstrata)');
  print('========================================');

  var pikachu = PokemonEletrico(
    numero: 25,
    nome: 'Pikachu',
    nivel: 20,
    hpAtual: 50,
    hpMaximo: 50,
    energia: 100,
  );

  var squirtle = PokemonAgua(
    numero: 7,
    nome: 'Squirtle',
    nivel: 15,
    hpAtual: 80,
    hpMaximo: 80,
    energia: 100,
  );

  var charmander = PokemonFogo(
    numero: 4,
    nome: 'Charmander',
    nivel: 12,
    hpAtual: 60,
    hpMaximo: 60,
    energia: 100,
  );

  // Criando as habilidades (cada uma e uma implementacao concreta da classe abstrata)
  var choque = ChoqueDoTrovao();
  var jato = JatoDAgua();
  var lancaChamas = LancaChamas();

  print('\n--- Pikachu usa Choque do Trovao em Squirtle ---');
  choque.usar(pikachu, squirtle);

  print('\n--- Squirtle usa Jato D\'Agua em Charmander ---');
  jato.usar(squirtle, charmander);

  print('\n--- Charmander usa Lanca-Chamas em Pikachu ---');
  lancaChamas.usar(charmander, pikachu);

  print('\n--- Status apos as habilidades ---');
  print('Pikachu: HP ${pikachu.hpAtual}/${pikachu.hpMaximo}, Energia: ${pikachu.energia}');
  print('Squirtle: HP ${squirtle.hpAtual}/${squirtle.hpMaximo}, Energia: ${squirtle.energia}');
  print('Charmander: HP ${charmander.hpAtual}/${charmander.hpMaximo}, Energia: ${charmander.energia}');
}
