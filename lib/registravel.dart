
// CONCEITO: Interface — define um contrato que as classes devem seguir.
// Diferente de heranca (extends), a interface nao fornece implementacao,
// apenas a assinatura dos metodos que devem ser implementados.
abstract class RegistravelNaPokedex {
  void marcarComoVisto();
  void marcarComoCapturado();
  void favoritar();
  void desfavoritar();
}
