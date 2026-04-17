import 'pokemon.dart';

// CONCEITO: Classe Abstrata — nao pode ser instanciada com Habilidade().
// Serve como modelo para as subclasses. O metodo usar() e abstrato:
// nao tem corpo aqui, e OBRIGATORIAMENTE implementado pelas subclasses.
// Diferenca de interface: a classe abstrata pode ter metodos COM implementacao
// (ex: um metodo concreto que as subclasses herdam), enquanto a interface
// so define o contrato.
abstract class Habilidade {
  String nome;
  int custoEnergia;

  Habilidade({required this.nome, required this.custoEnergia});

  // Metodo abstrato — cada subclasse implementa o seu proprio comportamento.
  void usar(Pokemon usuario, Pokemon alvo);
}

// CONCEITO: Heranca de classe abstrata — ChoqueDoTrovao herda de Habilidade
// e DEVE implementar o metodo abstrato usar().
class ChoqueDoTrovao extends Habilidade {
  ChoqueDoTrovao() : super(nome: 'Choque do Trovao', custoEnergia: 15);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.gastarEnergia(custoEnergia)) return;

    // Dano = ataque base do usuario + 5
    int dano = usuario.calcularAtaqueBase() + 5;
    print('${usuario.nome} usou $nome contra ${alvo.nome}! Dano: $dano');
    alvo.receberDano(dano);
  }
}

class JatoDAgua extends Habilidade {
  JatoDAgua() : super(nome: 'Jato D\'Agua', custoEnergia: 10);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.gastarEnergia(custoEnergia)) return;

    // Dano = ataque base do usuario + 3
    int dano = usuario.calcularAtaqueBase() + 3;
    print('${usuario.nome} usou $nome contra ${alvo.nome}! Dano: $dano');
    alvo.receberDano(dano);
  }
}

class LancaChamas extends Habilidade {
  LancaChamas() : super(nome: 'Lanca-Chamas', custoEnergia: 20);

  @override
  void usar(Pokemon usuario, Pokemon alvo) {
    if (!usuario.gastarEnergia(custoEnergia)) return;

    // Dano = ataque base do usuario + 7
    int dano = usuario.calcularAtaqueBase() + 7;
    print('${usuario.nome} usou $nome contra ${alvo.nome}! Dano: $dano');
    alvo.receberDano(dano);
  }
}
