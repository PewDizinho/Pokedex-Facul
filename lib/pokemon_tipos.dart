import 'pokemon.dart';

// CONCEITO: Heranca — PokemonFogo HERDA de Pokemon (extends Pokemon).
// Isso significa que PokemonFogo possui todos os atributos e metodos de Pokemon,
// alem de poder adicionar ou sobrescrever comportamentos.
class PokemonFogo extends Pokemon {
  PokemonFogo({
    required super.numero,
    required super.nome,
    required int nivel,
    required int hpAtual,
    required int hpMaximo,
    super.capturado,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.energia,
  }) : super(
          tipo: 'Fogo',
          nivel: nivel,
          hpAtual: hpAtual,
          hpMaximo: hpMaximo,
        );

  // CONCEITO: Sobrescrita de metodos (@override) — redefinimos o comportamento
  // de calcularAtaqueBase() para PokemonFogo com regra especifica: nivel * 3
  @override
  int calcularAtaqueBase() {
    return nivel * 3;
  }

  // CONCEITO: Sobrescrita — exibirFicha() e sobrescrito para incluir
  // a categoria do pokemon. Usamos super.exibirFicha() para reaproveitar
  // o codigo da classe pai.
  @override
  void exibirFicha() {
    print('=== POKEMON DE FOGO ===');
    super.exibirFicha();
    print('Ataque Base: ${calcularAtaqueBase()}');
  }
}

class PokemonAgua extends Pokemon {
  PokemonAgua({
    required super.numero,
    required super.nome,
    required int nivel,
    required int hpAtual,
    required int hpMaximo,
    super.capturado,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.energia,
  }) : super(
          tipo: 'Agua',
          nivel: nivel,
          hpAtual: hpAtual,
          hpMaximo: hpMaximo,
        );

  // Regra: ataque base = nivel * 2 + 10
  @override
  int calcularAtaqueBase() {
    return nivel * 2 + 10;
  }

  @override
  void exibirFicha() {
    print('=== POKEMON DE AGUA ===');
    super.exibirFicha();
    print('Ataque Base: ${calcularAtaqueBase()}');
  }
}

class PokemonEletrico extends Pokemon {
  PokemonEletrico({
    required super.numero,
    required super.nome,
    required int nivel,
    required int hpAtual,
    required int hpMaximo,
    super.capturado,
    super.proximaEvolucao,
    super.nivelEvolucao,
    super.energia,
  }) : super(
          tipo: 'Eletrico',
          nivel: nivel,
          hpAtual: hpAtual,
          hpMaximo: hpMaximo,
        );

  // Regra: ataque base = nivel * 2 + 15
  @override
  int calcularAtaqueBase() {
    return nivel * 2 + 15;
  }

  @override
  void exibirFicha() {
    print('=== POKEMON ELETRICO ===');
    super.exibirFicha();
    print('Ataque Base: ${calcularAtaqueBase()}');
  }
}
