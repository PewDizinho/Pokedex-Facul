import 'registravel.dart';

// CONCEITO: Classes e Objetos — a classe Pokemon e o molde (blueprint) que
// define os atributos e comportamentos de um pokemon. Cada instancia criada
// com Pokemon() e um objeto.
//
// CONCEITO: Interfaces — a classe Pokemon implementa a interface
// RegistravelNaPokedex usando "implements", sendo obrigada a fornecer
// implementacao para todos os metodos da interface (marcarComoVisto,
// marcarComoCapturado, favoritar, desfavoritar).
class Pokemon implements RegistravelNaPokedex {

  int numero;
  String nome;
  String tipo;

  // CONCEITO: Encapsulamento — os atributos de status sao privados (prefixo _)
  // para impedir que codigo externo altere valores diretamente, violando regras
  // de negocio (ex: HP negativo, nivel > 100). O acesso e feito por getters,
  // e a modificacao por metodos que validam as regras.
  int _nivel;
  int _hpAtual;
  int _hpMaximo;


  bool _capturado;
  bool _visto;
  bool _favorito;


  String? proximaEvolucao;
  int nivelEvolucao;

 
  int _energia;

  // CONCEITO: Construtor — inicializa o objeto com valores validos.
  // As validacoes no construtor garantem que nenhum objeto seja criado
  // em estado invalido.
  Pokemon({
    required this.numero,
    required this.nome,
    required this.tipo,
    required int nivel,
    required int hpAtual,
    required int hpMaximo,
    bool capturado = false,
    this.proximaEvolucao,
    this.nivelEvolucao = 0,
    int energia = 100,
  })  : _nivel = nivel.clamp(1, 100),
        _hpMaximo = hpMaximo > 0 ? hpMaximo : 1,
        _hpAtual = hpAtual,
        _capturado = capturado,
        _visto = capturado, // se ja foi capturado, ja foi visto
        _favorito = false,
        _energia = energia {
    // Garantir que hpAtual nao ultrapasse hpMaximo
    if (_hpAtual > _hpMaximo) {
      _hpAtual = _hpMaximo;
    }
    if (_hpAtual < 0) {
      _hpAtual = 0;
    }
  }

  // CONCEITO: Getters — permitem leitura dos atributos privados sem
  // permitir escrita direta. Isso e parte do encapsulamento.
  int get nivel => _nivel;
  int get hpAtual => _hpAtual;
  int get hpMaximo => _hpMaximo;
  bool get capturado => _capturado;
  bool get visto => _visto;
  bool get favorito => _favorito;
  int get energia => _energia;

  
  // Metodo que exibe todas as informacoes do pokemon de forma organizada.
  // Nas subclasses (Q6), esse metodo e sobrescrito para mostrar a categoria.
  void exibirFicha() {
    print('--- Ficha do Pokemon ---');
    print('Numero: $numero');
    print('Nome: $nome');
    print('Tipo: $tipo');
    print('Nivel: $_nivel');
    print('HP: $_hpAtual/$_hpMaximo');
    print('Energia: $_energia');
    print('Capturado: ${_capturado ? "Sim" : "Nao"}');
    print('Visto: ${_visto ? "Sim" : "Nao"}');
    print('Favorito: ${_favorito ? "Sim" : "Nao"}');
    if (proximaEvolucao != null) {
      print('Proxima Evolucao: $proximaEvolucao (nivel $nivelEvolucao)');
    } else {
      print('Proxima Evolucao: Nenhuma');
    }
    print('------------------------');
  }

 

  // subirNivel: aumenta o nivel do pokemon respeitando o limite de 100.
  // Valores negativos sao rejeitados.
  void subirNivel(int quantidade) {
    if (quantidade <= 0) {
      print('[$nome] Valor invalido. A quantidade deve ser positiva.');
      return;
    }
    _nivel = (_nivel + quantidade).clamp(1, 100);
    print('[$nome] Subiu de nivel! Nivel atual: $_nivel');
  }

  // receberDano: reduz o HP atual, sem permitir que fique negativo.
  void receberDano(int dano) {
    if (dano <= 0) {
      print('[$nome] Valor invalido. O dano deve ser positivo.');
      return;
    }
    _hpAtual = (_hpAtual - dano).clamp(0, _hpMaximo);
    print('[$nome] Recebeu $dano de dano! HP: $_hpAtual/$_hpMaximo');
    if (_hpAtual == 0) {
      print('[$nome] foi derrotado!');
    }
  }

  // curar: restaura HP sem ultrapassar o maximo.
  void curar(int valor) {
    if (valor <= 0) {
      print('[$nome] Valor invalido. O valor de cura deve ser positivo.');
      return;
    }
    _hpAtual = (_hpAtual + valor).clamp(0, _hpMaximo);
    print('[$nome] Foi curado! HP: $_hpAtual/$_hpMaximo');
  }


  // Um pokemon so evolui se tiver proximaEvolucao preenchido e nivel suficiente.
  // Ao evoluir: nome muda, proximaEvolucao fica nula, hpMaximo +20, hpAtual restaurado.
  void evoluir() {
    if (proximaEvolucao == null) {
      print('[$nome] Nao possui evolucao disponivel.');
      return;
    }
    if (_nivel < nivelEvolucao) {
      print('[$nome] Ainda nao atingiu o nivel necessario para evoluir (nivel $_nivel / necessario $nivelEvolucao).');
      return;
    }
    String nomeAntigo = nome;
    nome = proximaEvolucao!;
    proximaEvolucao = null;
    _hpMaximo += 20;
    _hpAtual = _hpMaximo;
    print('$nomeAntigo evoluiu para $nome! HP Maximo: $_hpMaximo');
  }


  // Na classe base, retorna um valor padrao. Subclasses sobrescrevem.
  // CONCEITO: Polimorfismo — cada subclasse pode ter sua propria versao deste metodo.
  int calcularAtaqueBase() {
    return _nivel * 2;
  }


  bool gastarEnergia(int custo) {
    if (custo > _energia) {
      print('[$nome] Energia insuficiente! (Energia: $_energia, Custo: $custo)');
      return false;
    }
    _energia -= custo;
    return true;
  }

 
  // CONCEITO: Interfaces — ao usar "implements", a classe Pokemon e obrigada
  // a implementar cada metodo definido na interface RegistravelNaPokedex.

  @override
  void marcarComoVisto() {
    _visto = true;
    print('[$nome] foi marcado como visto.');
  }

  @override
  void marcarComoCapturado() {
    _capturado = true;
    _visto = true; // Ao capturar, automaticamente marca como visto
    print('[$nome] foi capturado! (e marcado como visto)');
  }

  @override
  void favoritar() {
    if (!_capturado) {
      print('[$nome] Nao pode ser favoritado pois nao foi capturado.');
      return;
    }
    _favorito = true;
    print('[$nome] foi adicionado aos favoritos!');
  }

  @override
  void desfavoritar() {
    _favorito = false;
    print('[$nome] foi removido dos favoritos.');
  }
}
