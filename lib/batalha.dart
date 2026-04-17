import 'pokemon.dart';
import 'habilidade.dart';

// CONCEITO: Polimorfismo — esta funcao nao sabe qual habilidade especifica
// esta sendo usada. Ela apenas chama habilidade.usar(), e o Dart executa
// a versao correta automaticamente com base no tipo real do objeto.
// Nao ha if, switch ou teste manual de tipo (is, runtimeType).
void executarTurno(Pokemon atacante, Pokemon defensor, Habilidade habilidade) {
  print('\n>> ${atacante.nome} ataca ${defensor.nome} com ${habilidade.nome}!');
  habilidade.usar(atacante, defensor);

  if (defensor.hpAtual == 0) {
    print('*** ${defensor.nome} foi derrotado! ***');
  } else {
    print('${defensor.nome} ainda tem ${defensor.hpAtual}/${defensor.hpMaximo} HP.');
  }
}
