
import '../lib/pokemon.dart';

void executar() {
  print('');
  print('========================================');
  print('  EXERCICIO 9 - Interface');
  print('========================================');

  var eevee = Pokemon(
    numero: 133,
    nome: 'Eevee',
    tipo: 'Normal',
    nivel: 15,
    hpAtual: 55,
    hpMaximo: 55,
  );

  var jigglypuff = Pokemon(
    numero: 39,
    nome: 'Jigglypuff',
    tipo: 'Normal',
    nivel: 20,
    hpAtual: 115,
    hpMaximo: 115,
  );

  // Demonstrando as regras da interface

  print('\n--- Tentando favoritar Eevee sem capturar ---');
  eevee.favoritar(); // Nao pode: nao foi capturado

  print('\n--- Marcando Eevee como visto ---');
  eevee.marcarComoVisto();
  print('Eevee visto: ${eevee.visto}, capturado: ${eevee.capturado}');

  print('\n--- Capturando Eevee (marca como visto automaticamente) ---');
  eevee.marcarComoCapturado();
  print('Eevee visto: ${eevee.visto}, capturado: ${eevee.capturado}');

  print('\n--- Agora favoritando Eevee (ja foi capturado) ---');
  eevee.favoritar();
  print('Eevee favorito: ${eevee.favorito}');

  print('\n--- Desfavoritando Eevee ---');
  eevee.desfavoritar();
  print('Eevee favorito: ${eevee.favorito}');

  print('\n--- Capturando e favoritando Jigglypuff ---');
  jigglypuff.marcarComoCapturado();
  jigglypuff.favoritar();
  print('Jigglypuff visto: ${jigglypuff.visto}, capturado: ${jigglypuff.capturado}, favorito: ${jigglypuff.favorito}');
}
