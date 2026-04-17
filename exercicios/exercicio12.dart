
import '../lib/pokemon.dart';
import '../lib/pokemon_tipos.dart';
import '../lib/pokedex.dart';
import '../lib/habilidade.dart';
import '../lib/batalha.dart';

void executar() {

  // =============================================
  // 1. CADASTRO — pelo menos 8 pokemons, 3+ tipos
  // =============================================
  var pokedex = Pokedex();

  // Tipo Fogo (PokemonFogo — heranca)
  var charmander = PokemonFogo(
    numero: 4, nome: 'Charmander', nivel: 16, hpAtual: 39, hpMaximo: 39,
    proximaEvolucao: 'Charmeleon', nivelEvolucao: 16, energia: 100,
  );
  var vulpix = PokemonFogo(
    numero: 37, nome: 'Vulpix', nivel: 20, hpAtual: 38, hpMaximo: 38,
    energia: 100,
  );
  var growlithe = PokemonFogo(
    numero: 58, nome: 'Growlithe', nivel: 30, hpAtual: 55, hpMaximo: 55,
    proximaEvolucao: 'Arcanine', nivelEvolucao: 35, energia: 100,
  );

  // Tipo Agua (PokemonAgua — heranca)
  var squirtle = PokemonAgua(
    numero: 7, nome: 'Squirtle', nivel: 12, hpAtual: 44, hpMaximo: 44,
    proximaEvolucao: 'Wartortle', nivelEvolucao: 16, energia: 100,
  );
  var psyduck = PokemonAgua(
    numero: 54, nome: 'Psyduck', nivel: 22, hpAtual: 50, hpMaximo: 50,
    energia: 100,
  );

  // Tipo Eletrico (PokemonEletrico — heranca)
  var pikachu = PokemonEletrico(
    numero: 25, nome: 'Pikachu', nivel: 25, hpAtual: 35, hpMaximo: 35,
    proximaEvolucao: 'Raichu', nivelEvolucao: 25, energia: 100,
  );
  var magnemite = PokemonEletrico(
    numero: 81, nome: 'Magnemite', nivel: 18, hpAtual: 25, hpMaximo: 25,
    energia: 100,
  );

  // Tipo generico (Pokemon base)
  var eevee = Pokemon(
    numero: 133, nome: 'Eevee', tipo: 'Normal', nivel: 15,
    hpAtual: 55, hpMaximo: 55, energia: 100,
  );

  // Adicionando todos a Pokedex
  print('\n=== CADASTRANDO POKEMONS ===');
  pokedex.adicionarPokemon(charmander);
  pokedex.adicionarPokemon(vulpix);
  pokedex.adicionarPokemon(growlithe);
  pokedex.adicionarPokemon(squirtle);
  pokedex.adicionarPokemon(psyduck);
  pokedex.adicionarPokemon(pikachu);
  pokedex.adicionarPokemon(magnemite);
  pokedex.adicionarPokemon(eevee);


  print('\n=== REGISTROS (Interface RegistravelNaPokedex) ===');
  charmander.marcarComoVisto();
  vulpix.marcarComoCapturado();
  squirtle.marcarComoCapturado();
  pikachu.marcarComoCapturado();
  psyduck.marcarComoCapturado();
  growlithe.marcarComoVisto();
  magnemite.marcarComoCapturado();
  eevee.marcarComoCapturado();

 
  print('\n=== FAVORITOS ===');
  pikachu.favoritar();     // OK — capturado
  squirtle.favoritar();    // OK — capturado
  charmander.favoritar();  // Nao pode — so visto, nao capturado
 
  print('\n=== FILTROS ===');

  print('\n--- Capturados ---');
  for (var p in pokedex.listarCapturados()) {
    print('  ${p.nome} (#${p.numero})');
  }

  print('\n--- Tipo Fogo ---');
  for (var p in pokedex.listarPorTipo('fogo')) {
    print('  ${p.nome} (#${p.numero})');
  }

  print('\n--- Nivel >= 20 ---');
  for (var p in pokedex.listarAcimaDoNivel(20)) {
    print('  ${p.nome} (#${p.numero}) - Nivel ${p.nivel}');
  }

  print('\n--- Podem Evoluir ---');
  for (var p in pokedex.listarQuePodemEvoluir()) {
    print('  ${p.nome} -> ${p.proximaEvolucao} (nivel ${p.nivel} >= ${p.nivelEvolucao})');
  }


  print('\n=== EVOLUCAO ===');
  print('Charmander (nivel ${charmander.nivel}, precisa ${charmander.nivelEvolucao}):');
  charmander.evoluir(); // Evolui para Charmeleon
  charmander.exibirFicha();

  print('\nPikachu (nivel ${pikachu.nivel}, precisa ${pikachu.nivelEvolucao}):');
  pikachu.evoluir(); // Evolui para Raichu
  pikachu.exibirFicha();


  print('\n=== BATALHA 1: Raichu vs Psyduck ===');
  var choque = ChoqueDoTrovao();
  var jato = JatoDAgua();

  executarTurno(pikachu, psyduck, choque); // Raichu ataca Psyduck
  executarTurno(psyduck, pikachu, jato);   // Psyduck contra-ataca
  executarTurno(pikachu, psyduck, choque); // Raichu ataca novamente

  print('\n=== BATALHA 2: Vulpix vs Squirtle ===');
  var lancaChamas = LancaChamas();

  executarTurno(vulpix, squirtle, lancaChamas); // Vulpix ataca Squirtle
  executarTurno(squirtle, vulpix, jato);         // Squirtle contra-ataca
  executarTurno(vulpix, squirtle, lancaChamas); // Vulpix ataca novamente


  print('\n=== CONSULTAS COM FUNCOES ANONIMAS ===');

  print('\n--- HP abaixo de 30 ---');
  var hpBaixo = pokedex.pokemons.where((p) => p.hpAtual < 30).toList();
  for (var p in hpBaixo) {
    print('  ${p.nome} - HP: ${p.hpAtual}/${p.hpMaximo}');
  }

  print('\n--- Ordenados por nome (A-Z) ---');
  var porNome = List<Pokemon>.from(pokedex.pokemons);
  porNome.sort((a, b) => a.nome.compareTo(b.nome));
  for (var p in porNome) {
    print('  ${p.nome}');
  }

  print('\n--- Ordenados por nivel (decrescente) ---');
  var porNivel = List<Pokemon>.from(pokedex.pokemons);
  porNivel.sort((a, b) => b.nivel.compareTo(a.nivel));
  for (var p in porNivel) {
    print('  ${p.nome} - Nivel: ${p.nivel}');
  }

  print('\n--- Favoritos ---');
  var favoritos = pokedex.pokemons.where((p) => p.favorito).toList();
  for (var p in favoritos) {
    print('  ${p.nome}');
  }


  print('\n=== ESTATISTICAS FINAIS ===');
  print('Total de Pokemons: ${pokedex.totalPokemons()}');

  print('\nQuantidade por Tipo:');
  pokedex.quantidadePorTipo().forEach((tipo, qtd) {
    print('  $tipo: $qtd');
  });

  print('\nMedia de Nivel: ${pokedex.mediaDeNivel().toStringAsFixed(1)}');
  print('Percentual Capturados: ${pokedex.percentualCapturados().toStringAsFixed(1)}%');
}
