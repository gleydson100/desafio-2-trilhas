import 'dart:io';
import 'dart:math';

import 'package:quiz_galactico/quiz_galactico.dart';
import 'package:test/test.dart';

void main() {
  group('normalizarResposta', () {
    test('aceita letras maiúsculas e minúsculas', () {
      expect(normalizarResposta('A'), 'A');
      expect(normalizarResposta('a'), 'A');
      expect(normalizarResposta('b'), 'B');
      expect(normalizarResposta('C'), 'C');
      expect(normalizarResposta('d'), 'D');
    });

    test('ignora espaços antes e depois da letra', () {
      expect(normalizarResposta('  c  '), 'C');
    });

    test('retorna null quando o jogador só aperta Enter', () {
      expect(normalizarResposta(''), isNull);
      expect(normalizarResposta('   '), isNull);
    });

    test('retorna null para alternativas inválidas', () {
      for (final entrada in ['e', 'Z', '1', 'ab', 'Júpiter', 'A)']) {
        expect(
          normalizarResposta(entrada),
          isNull,
          reason: 'a entrada "$entrada" deveria ser inválida',
        );
      }
    });
  });

  group('verificarResposta', () {
    const pergunta = Pergunta(
      nivel: Nivel.facil,
      enunciado: 'Qual é o maior planeta do Sistema Solar?',
      alternativas: ['Júpiter', 'Saturno', 'Netuno', 'Terra'],
      respostaCorreta: 'A',
      curiosidade: 'Júpiter é enorme.',
    );

    test('reconhece a resposta correta', () {
      expect(verificarResposta(pergunta, 'A'), isTrue);
    });

    test('reconhece as respostas incorretas', () {
      expect(verificarResposta(pergunta, 'B'), isFalse);
      expect(verificarResposta(pergunta, 'C'), isFalse);
      expect(verificarResposta(pergunta, 'D'), isFalse);
    });

    test('funciona junto com a normalização (letra minúscula)', () {
      final resposta = normalizarResposta('a')!;
      expect(verificarResposta(pergunta, resposta), isTrue);
    });

    test('monta o texto da alternativa correta', () {
      expect(pergunta.alternativaCorreta, 'A) Júpiter');
    });
  });

  group('calcularPercentual', () {
    test('calcula a porcentagem de acertos', () {
      expect(calcularPercentual(4, 5), 80);
      expect(calcularPercentual(5, 5), 100);
      expect(calcularPercentual(0, 5), 0);
      expect(calcularPercentual(2, 3), 67);
    });

    test('não divide por zero', () {
      expect(calcularPercentual(0, 0), 0);
    });
  });

  group('mensagemFinal', () {
    test('usa o nome do jogador', () {
      expect(mensagemFinal('Ana', 3, 5), contains('Ana'));
    });

    test('muda conforme o desempenho', () {
      // Faixas: 5 acertos | 4 | 2 ou 3 | 1 | 0
      final mensagens = <String>{};
      for (var acertos = 0; acertos <= 5; acertos++) {
        mensagens.add(mensagemFinal('Ana', acertos, 5));
      }
      expect(mensagens.length, 5);
    });

    test('reconhece um resultado perfeito', () {
      expect(mensagemFinal('Ana', 5, 5), contains('perfeição'));
      expect(mensagemFinal('Ana', 4, 5), isNot(contains('perfeição')));
    });
  });

  group('bancoDePerguntas', () {
    test('tem pelo menos 5 perguntas', () {
      expect(bancoDePerguntas.length, greaterThanOrEqualTo(5));
    });

    test('cada pergunta tem 4 alternativas diferentes e preenchidas', () {
      for (final pergunta in bancoDePerguntas) {
        expect(pergunta.alternativas.length, 4, reason: pergunta.enunciado);
        expect(pergunta.alternativas.toSet().length, 4,
            reason: 'alternativas repetidas em: ${pergunta.enunciado}');
        for (final alternativa in pergunta.alternativas) {
          expect(alternativa.trim(), isNotEmpty, reason: pergunta.enunciado);
        }
      }
    });

    test('a resposta correta de cada pergunta é A, B, C ou D', () {
      for (final pergunta in bancoDePerguntas) {
        expect(letrasDasAlternativas, contains(pergunta.respostaCorreta),
            reason: pergunta.enunciado);
      }
    });

    test('cada pergunta tem enunciado e curiosidade', () {
      for (final pergunta in bancoDePerguntas) {
        expect(pergunta.enunciado.trim(), isNotEmpty);
        expect(pergunta.curiosidade.trim(), isNotEmpty,
            reason: pergunta.enunciado);
      }
    });

    test('não há perguntas repetidas', () {
      final enunciados = bancoDePerguntas.map((p) => p.enunciado).toSet();
      expect(enunciados.length, bancoDePerguntas.length);
    });

    test('cada nível tem pelo menos 5 perguntas', () {
      for (final nivel in Nivel.values) {
        final doNivel = bancoDePerguntas.where((p) => p.nivel == nivel);
        expect(doNivel.length, greaterThanOrEqualTo(5), reason: nivel.nome);
      }
    });
  });
  group('funções de tela', () {
    test('quebrarTexto não passa da largura nem corta palavras', () {
      const texto = 'O Sol também é uma estrela! Depois dele, a mais próxima '
          'é Proxima Centauri, a cerca de 4,2 anos-luz de distância.';
      final linhas = quebrarTexto(texto, largura: 30);

      expect(linhas.length, greaterThan(1));
      for (final linha in linhas) {
        expect(linha.length, lessThanOrEqualTo(30));
      }
      expect(linhas.join(' '), texto);
    });

    test('centralizar deixa o texto no meio', () {
      expect(centralizar('Dart', 10), '   Dart   ');
      expect(centralizar('Quiz', 9), '  Quiz   ');
    });

    test('barraDeDesempenho mostra um * para cada acerto', () {
      expect(barraDeDesempenho(3, 5), '[***--]');
      expect(barraDeDesempenho(0, 2), '[--]');
    });
  });
  group('níveis e embaralhamento', () {
    test('contarPerguntasDoNivel conta 5 perguntas por nível', () {
      for (final nivel in Nivel.values) {
        expect(contarPerguntasDoNivel(bancoDePerguntas, nivel), 5);
      }
    });

    test('um nível escolhido traz só perguntas daquele nível', () {
      for (final nivel in Nivel.values) {
        final perguntas = selecionarPerguntas(bancoDePerguntas, nivel);
        expect(perguntas.length, 5);
        expect(perguntas.every((p) => p.nivel == nivel), isTrue);
      }
    });

    test('a missão completa traz todas as perguntas, do fácil ao difícil', () {
      final perguntas = selecionarPerguntas(bancoDePerguntas, null);

      expect(perguntas.length, bancoDePerguntas.length);
      expect(perguntas.toSet(), bancoDePerguntas.toSet());
      for (var i = 1; i < perguntas.length; i++) {
        expect(
          perguntas[i].nivel.index,
          greaterThanOrEqualTo(perguntas[i - 1].nivel.index),
        );
      }
    });

    test('a ordem das perguntas é embaralhada', () {
      final ordemOriginal =
          bancoDePerguntas.where((p) => p.nivel == Nivel.facil).toList();
      var mudouAlgumaVez = false;

      for (var semente = 0; semente < 10; semente++) {
        final embaralhadas = selecionarPerguntas(
          bancoDePerguntas,
          Nivel.facil,
          sorteio: Random(semente),
        );
        expect(embaralhadas.toSet(), ordemOriginal.toSet());
        if (!_mesmaOrdem(embaralhadas, ordemOriginal)) {
          mudouAlgumaVez = true;
        }
      }
      expect(mudouAlgumaVez, isTrue);
    });
  });
  group('ranking', () {
    const ana = Resultado(
      nome: 'Ana',
      modo: 'Completo',
      acertos: 12,
      total: 15,
      pontos: 240,
    );
    const bruno = Resultado(
      nome: 'Bruno',
      modo: 'Fácil',
      acertos: 5,
      total: 5,
      pontos: 50,
    );
    const carla = Resultado(
      nome: 'Carla',
      modo: 'Médio',
      acertos: 3,
      total: 5,
      pontos: 50,
    );

    test('converte um resultado em linha e de volta', () {
      final linha = resultadoParaLinha(ana);
      expect(linha, 'Ana;Completo;12;15;240');

      final lido = linhaParaResultado(linha)!;
      expect(lido.nome, 'Ana');
      expect(lido.modo, 'Completo');
      expect(lido.acertos, 12);
      expect(lido.total, 15);
      expect(lido.pontos, 240);
    });

    test('troca o ";" do nome para não estragar o arquivo', () {
      const resultado = Resultado(
        nome: 'Leo;Silva',
        modo: 'Fácil',
        acertos: 1,
        total: 5,
        pontos: 10,
      );
      expect(
          linhaParaResultado(resultadoParaLinha(resultado))!.nome, 'Leo,Silva');
    });

    test('ignora linhas inválidas', () {
      expect(linhaParaResultado(''), isNull);
      expect(linhaParaResultado('qualquer coisa'), isNull);
      expect(linhaParaResultado('Ana;Fácil;x;5;10'), isNull);
      expect(linhaParaResultado(';Fácil;1;5;10'), isNull);
    });

    test('ordena por pontos e, no empate, pela porcentagem de acertos', () {
      final ordenado = ordenarRanking([carla, ana, bruno]);
      expect(ordenado.map((r) => r.nome).toList(), ['Ana', 'Bruno', 'Carla']);
    });

    test('ordenar não altera a lista original', () {
      final original = [carla, ana, bruno];
      ordenarRanking(original);
      expect(original.map((r) => r.nome).toList(), ['Carla', 'Ana', 'Bruno']);
    });

    group('arquivo', () {
      late Directory pasta;
      late String caminho;

      setUp(() {
        pasta = Directory.systemTemp.createTempSync('quiz_galactico_');
        caminho = '${pasta.path}${Platform.pathSeparator}ranking.txt';
      });

      tearDown(() {
        pasta.deleteSync(recursive: true);
      });

      test('começa vazio quando o arquivo ainda não existe', () {
        expect(carregarRanking(caminho: caminho), isEmpty);
      });

      test('salva e carrega os resultados', () {
        expect(salvarNoRanking(ana, caminho: caminho), isTrue);
        expect(salvarNoRanking(bruno, caminho: caminho), isTrue);

        final carregado = carregarRanking(caminho: caminho);
        expect(carregado.map((r) => r.nome).toList(), ['Ana', 'Bruno']);
        expect(carregado.first.modo, 'Completo');
      });

      test('ignora linhas estragadas no arquivo', () {
        File(caminho).writeAsStringSync(
          'Ana;Completo;12;15;240\nlinha estragada\n\nBruno;Fácil;5;5;50\n',
        );
        expect(carregarRanking(caminho: caminho).length, 2);
      });

      test('avisa quando não consegue salvar', () {
        final caminhoInvalido =
            '${pasta.path}${Platform.pathSeparator}nao_existe'
            '${Platform.pathSeparator}ranking.txt';
        expect(salvarNoRanking(ana, caminho: caminhoInvalido), isFalse);
      });
    });
  });
}

bool _mesmaOrdem(List<Pergunta> a, List<Pergunta> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (!identical(a[i], b[i])) {
      return false;
    }
  }
  return true;
}
