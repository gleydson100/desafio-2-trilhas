/// Níveis de dificuldade das perguntas.
///
/// Cada nível vale uma quantidade diferente de pontos por acerto:
/// quanto mais difícil a pergunta, mais pontos ela vale no ranking.
enum Nivel {
  facil('Fácil', 10),
  medio('Médio', 20),
  dificil('Difícil', 30);

  const Nivel(this.nome, this.pontos);

  /// Nome do nível como aparece na tela.
  final String nome;

  /// Pontos ganhos a cada resposta correta neste nível.
  final int pontos;
}

/// Letras que identificam as quatro alternativas de cada pergunta.
const List<String> letrasDasAlternativas = ['A', 'B', 'C', 'D'];

/// Representa uma pergunta do quiz, com suas quatro alternativas.
class Pergunta {
  const Pergunta({
    required this.nivel,
    required this.enunciado,
    required this.alternativas,
    required this.respostaCorreta,
    required this.curiosidade,
  });

  /// O nível de dificuldade da pergunta.
  final Nivel nivel;

  /// O texto da pergunta.
  final String enunciado;

  /// As quatro alternativas, na ordem A, B, C e D.
  final List<String> alternativas;

  /// A letra da alternativa correta: 'A', 'B', 'C' ou 'D'.
  final String respostaCorreta;

  /// Um fato curioso mostrado depois que o jogador responde.
  final String curiosidade;

  /// Texto completo da alternativa correta. Exemplo: "A) Júpiter".
  String get alternativaCorreta {
    final posicao = letrasDasAlternativas.indexOf(respostaCorreta);
    return '$respostaCorreta) ${alternativas[posicao]}';
  }
}
