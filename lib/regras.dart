import 'dart:math';

import 'pergunta.dart';

/// Transforma o que o jogador digitou em uma letra de alternativa válida.
///
/// Aceita letras maiúsculas ou minúsculas e ignora espaços nas pontas:
/// "a", " B " e "c" viram "A", "B" e "C".
///
/// Retorna `null` quando a resposta é inválida: vazia (o jogador só apertou
/// Enter), uma letra fora de A–D, um número ou uma palavra.
String? normalizarResposta(String entrada) {
  final resposta = entrada.trim().toUpperCase();

  if (letrasDasAlternativas.contains(resposta)) {
    return resposta;
  }
  return null;
}

/// Retorna `true` se a [resposta] (já normalizada) for a alternativa correta.
bool verificarResposta(Pergunta pergunta, String resposta) {
  return resposta == pergunta.respostaCorreta;
}

/// Calcula a porcentagem de acertos, arredondada para um número inteiro.
int calcularPercentual(int acertos, int total) {
  if (total == 0) {
    return 0;
  }
  return (acertos * 100 / total).round();
}

/// Mensagem final, que muda de acordo com o desempenho do jogador.
String mensagemFinal(String nome, int acertos, int total) {
  final percentual = calcularPercentual(acertos, total);

  if (total > 0 && acertos == total) {
    return 'Missão cumprida com perfeição, $nome! Você tem talento de astronauta!';
  } else if (percentual >= 70) {
    return 'Excelente, $nome! Seu conhecimento está em órbita alta!';
  } else if (percentual >= 40) {
    return 'Bom voo, $nome! Ainda há muitas galáxias para explorar.';
  } else if (acertos > 0) {
    return 'Houston, temos um problema... Mas todo astronauta começa no treinamento, $nome. Tente de novo!';
  } else {
    return 'Pouso forçado, $nome! Nenhum acerto desta vez, mas a próxima missão vai ser melhor.';
  }
}

/// Conta quantas perguntas do [banco] são do [nivel] informado.
int contarPerguntasDoNivel(List<Pergunta> banco, Nivel nivel) {
  var quantidade = 0;
  for (final pergunta in banco) {
    if (pergunta.nivel == nivel) {
      quantidade++;
    }
  }
  return quantidade;
}

/// Escolhe as perguntas da rodada e embaralha a ordem delas.
///
/// - Se um [nivel] for informado, usa só as perguntas desse nível.
/// - Se [nivel] for `null` (missão completa), usa todas as perguntas,
///   começando pelas fáceis e terminando nas difíceis.
///
/// A lista original não é alterada: o embaralhamento é feito numa cópia.
/// O parâmetro [sorteio] é opcional e serve para os testes automáticos.
List<Pergunta> selecionarPerguntas(
  List<Pergunta> banco,
  Nivel? nivel, {
  Random? sorteio,
}) {
  final selecionadas = <Pergunta>[];

  for (final nivelAtual in Nivel.values) {
    if (nivel == null || nivel == nivelAtual) {
      final doNivel = banco.where((p) => p.nivel == nivelAtual).toList();
      doNivel.shuffle(sorteio);
      selecionadas.addAll(doNivel);
    }
  }
  return selecionadas;
}
