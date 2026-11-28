import 'regras.dart';

/// Guarda o resultado de uma partida: quem jogou, em qual nível,
/// quantas perguntas acertou e quantos pontos fez.
class Resultado {
  const Resultado({
    required this.nome,
    required this.modo,
    required this.acertos,
    required this.total,
    required this.pontos,
  });

  /// Nome do jogador.
  final String nome;

  /// Nível escolhido: "Fácil", "Médio", "Difícil" ou "Completo".
  final String modo;

  /// Quantidade de respostas corretas.
  final int acertos;

  /// Quantidade de perguntas da partida.
  final int total;

  /// Pontos conquistados (cada nível vale uma quantidade de pontos).
  final int pontos;

  /// Porcentagem de acertos, de 0 a 100.
  int get percentual => calcularPercentual(acertos, total);
}
