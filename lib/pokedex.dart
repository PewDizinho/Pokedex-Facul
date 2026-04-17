import 'pokemon.dart';

class Pokedex {
  // CONCEITO: Colecoes — List<Pokemon> armazena os pokemons cadastrados.
  // A lista e privada (_pokemons) para garantir encapsulamento.
  final List<Pokemon> _pokemons = [];

  // Getter para acessar a lista (somente leitura)
  List<Pokemon> get pokemons => List.unmodifiable(_pokemons);

  // Adiciona um pokemon, impedindo duplicatas pelo numero.
  void adicionarPokemon(Pokemon p) {
    // CONCEITO: Funcao anonima — .any() recebe uma funcao anonima
    // (closure) que verifica se ja existe um pokemon com o mesmo numero.
    bool existe = _pokemons.any((pokemon) => pokemon.numero == p.numero);
    if (existe) {
      print('Pokemon #${p.numero} ja esta cadastrado na Pokedex.');
      return;
    }
    _pokemons.add(p);
    print('${p.nome} (#${p.numero}) adicionado a Pokedex!');
  }

  // Remove pokemon por numero e indica se a remocao aconteceu.
  bool removerPokemonPorNumero(int numero) {
    int tamanhoAntes = _pokemons.length;
    _pokemons.removeWhere((p) => p.numero == numero);
    bool removido = _pokemons.length < tamanhoAntes;
    if (removido) {
      print('Pokemon #$numero removido da Pokedex.');
    } else {
      print('Pokemon #$numero nao encontrado na Pokedex.');
    }
    return removido;
  }

  // Busca por numero — retorna o objeto ou null.
  Pokemon? buscarPorNumero(int numero) {
    for (var p in _pokemons) {
      if (p.numero == numero) return p;
    }
    return null;
  }

  // Lista todos os pokemons cadastrados.
  void listarTodos() {
    if (_pokemons.isEmpty) {
      print('Pokedex vazia.');
      return;
    }
    print('\n=== TODOS OS POKEMONS DA POKEDEX ===');
    for (var p in _pokemons) {
      p.exibirFicha();
    }
  }



  // CONCEITO: Funcao anonima - .where() recebe uma funcao anonima que
  // retorna true/false para cada elemento. Apenas os que retornam true
  // sao incluidos no resultado.

  List<Pokemon> listarCapturados() {
    return _pokemons.where((p) => p.capturado).toList();
  }

  // Comparacao case-insensitive usando .toLowerCase()
  List<Pokemon> listarPorTipo(String tipo) {
    return _pokemons
        .where((p) => p.tipo.toLowerCase() == tipo.toLowerCase())
        .toList();
  }

  List<Pokemon> listarAcimaDoNivel(int nivelMinimo) {
    return _pokemons.where((p) => p.nivel >= nivelMinimo).toList();
  }

  // Considera apenas pokemons com proxima evolucao E nivel suficiente.
  List<Pokemon> listarQuePodemEvoluir() {
    return _pokemons
        .where((p) => p.proximaEvolucao != null && p.nivel >= p.nivelEvolucao)
        .toList();
  }



  int totalPokemons() {
    return _pokemons.length;
  }

  // CONCEITO: Map — agrupa pokemons por tipo usando Map<String, int>.
  // O Map e uma colecao de pares chave-valor.
  Map<String, int> quantidadePorTipo() {
    Map<String, int> contagem = {};
    for (var p in _pokemons) {
      contagem[p.tipo] = (contagem[p.tipo] ?? 0) + 1;
    }
    return contagem;
  }

  double mediaDeNivel() {
    if (_pokemons.isEmpty) return 0;
    int soma = _pokemons.fold(0, (total, p) => total + p.nivel);
    return soma / _pokemons.length;
  }

  double percentualCapturados() {
    if (_pokemons.isEmpty) return 0;
    int capturados = _pokemons.where((p) => p.capturado).length;
    return (capturados / _pokemons.length) * 100;
  }
}
