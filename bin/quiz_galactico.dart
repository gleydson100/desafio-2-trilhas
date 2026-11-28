import 'package:quiz_galactico/quiz_galactico.dart';

/// Ponto de partida do Quiz Galáctico (executado com `dart run`).
void main() {
  mostrarBoasVindas();

  final nome = lerNome();
  print('');
  print(verde('Boas-vindas a bordo, $nome! Prepare-se para a decolagem.'));

  // O ranking fica salvo no arquivo ranking.txt entre uma execução e outra.
  final ranking = carregarRanking();
  mostrarRecorde(ranking);

  var rodada = 0;
  bool jogarNovamente;

  // Cada volta deste laço é uma partida completa.
  do {
    rodada++;
    if (rodada > 1) {
      print('');
      print(ciano(negrito('Rodada $rodada — nova missão, $nome!')));
    }

    final nivel = escolherNivel(nome);
    final modo = nivel == null ? 'Completo' : nivel.nome;
    final perguntas = selecionarPerguntas(bancoDePerguntas, nivel);

    contagemRegressiva();
    final resultado = jogarRodada(nome, modo, perguntas);
    mostrarResultado(resultado);

    ranking.add(resultado);
    final salvou = salvarNoRanking(resultado);
    mostrarRanking(ranking, destaque: resultado);
    if (!salvou) {
      print(amarelo('Não foi possível salvar o arquivo $arquivoDoRanking. '
          'O ranking vale só até você fechar o jogo.'));
    }

    print('');
    jogarNovamente = perguntarSimOuNao('$nome, quer jogar novamente? (S/N): ');
  } while (jogarNovamente);

  mostrarDespedida(nome);
}

/// Apresenta as [perguntas] uma de cada vez, confere as respostas
/// e devolve o resultado da partida.
Resultado jogarRodada(String nome, String modo, List<Pergunta> perguntas) {
  var acertos = 0;
  var pontos = 0;

  for (var i = 0; i < perguntas.length; i++) {
    final pergunta = perguntas[i];
    mostrarPergunta(pergunta, i + 1, perguntas.length);

    final resposta = lerAlternativa(nome);

    if (verificarResposta(pergunta, resposta)) {
      acertos++;
      pontos += pergunta.nivel.pontos;
      print(verde('${elogioAleatorio()}, $nome! Resposta correta. '
          '(+${pergunta.nivel.pontos} pontos)'));
    } else {
      print(vermelho('Resposta incorreta, $nome.'));
      print('   A alternativa correta era: '
          '${negrito(pergunta.alternativaCorreta)}');
    }

    mostrarCuriosidade(pergunta);
    print(apagado('Placar: $acertos de ${i + 1}'));
  }

  return Resultado(
    nome: nome,
    modo: modo,
    acertos: acertos,
    total: perguntas.length,
    pontos: pontos,
  );
}
