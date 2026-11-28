import 'dart:io';
import 'dart:math';

import 'pergunta.dart';
import 'ranking.dart';
import 'regras.dart';
import 'resultado.dart';

// ---------------------------------------------------------------------------
// Cores
// ---------------------------------------------------------------------------

/// As cores só são usadas quando o terminal entende os códigos ANSI.
/// Em terminais sem suporte, o texto aparece normal (sem símbolos estranhos).
final bool _usarCores = stdout.supportsAnsiEscapes;

String _colorir(String texto, String codigoDaCor) {
  if (!_usarCores) {
    return texto;
  }
  return '\x1B[${codigoDaCor}m$texto\x1B[0m';
}

String negrito(String texto) => _colorir(texto, '1');
String apagado(String texto) => _colorir(texto, '2');
String vermelho(String texto) => _colorir(texto, '31');
String verde(String texto) => _colorir(texto, '32');
String amarelo(String texto) => _colorir(texto, '33');
String magenta(String texto) => _colorir(texto, '35');
String ciano(String texto) => _colorir(texto, '36');

// ---------------------------------------------------------------------------
// Funções de apoio
// ---------------------------------------------------------------------------

/// Largura padrão das linhas e molduras do jogo.
const int larguraDaTela = 60;

/// Quebra um texto longo em linhas de até [largura] caracteres,
/// sem cortar nenhuma palavra no meio.
List<String> quebrarTexto(String texto, {int largura = larguraDaTela}) {
  final linhas = <String>[];
  var linhaAtual = '';

  for (final palavra in texto.split(' ')) {
    if (linhaAtual.isEmpty) {
      linhaAtual = palavra;
    } else if (linhaAtual.length + 1 + palavra.length <= largura) {
      linhaAtual = '$linhaAtual $palavra';
    } else {
      linhas.add(linhaAtual);
      linhaAtual = palavra;
    }
  }

  if (linhaAtual.isNotEmpty) {
    linhas.add(linhaAtual);
  }
  return linhas;
}

/// Coloca um texto no centro de um espaço de [largura] caracteres.
String centralizar(String texto, int largura) {
  final espacoQueSobra = largura - texto.length;
  if (espacoQueSobra <= 0) {
    return texto;
  }
  final esquerda = espacoQueSobra ~/ 2;
  final direita = espacoQueSobra - esquerda;
  return '${' ' * esquerda}$texto${' ' * direita}';
}

/// Desenha uma moldura com as [linhas] centralizadas dentro dela.
void mostrarMoldura(List<String> linhas, {String Function(String)? cor}) {
  final pintar = cor ?? ciano;
  final larguraInterna = larguraDaTela - 2;

  print(pintar('╔${'═' * larguraInterna}╗'));
  for (final linha in linhas) {
    print(pintar('║${centralizar(linha, larguraInterna)}║'));
  }
  print(pintar('╚${'═' * larguraInterna}╝'));
}

/// Linha separadora entre as perguntas.
void mostrarSeparador() {
  print(apagado('─' * larguraDaTela));
}

// ---------------------------------------------------------------------------
// Telas do jogo
// ---------------------------------------------------------------------------

const String _foguete = r'''
        *          .              /\              .         *
             .            *      /  \      .
   .               .            | () |           *        .
          *                     |    |    .
               .         *     /|    |\              .
     *                        /_|____|_\        *
            .        .          /_/\_\     .           *
                *                (  )          .
''';

/// Mostra o nome do quiz, a mensagem de boas-vindas e as regras.
void mostrarBoasVindas() {
  print(ciano(_foguete));
  mostrarMoldura([
    '',
    'Q U I Z   G A L Á C T I C O',
    '',
    'Uma viagem de perguntas pelo Sistema Solar e além!',
    '',
  ]);
  print('');
  print(negrito('Boas-vindas, tripulante!'));
  print('Teste seus conhecimentos sobre planetas, estrelas e a');
  print('história da exploração espacial.');
  print('');
  print(amarelo('Como jogar:'));
  print('  • Cada pergunta tem 4 alternativas: A, B, C e D.');
  print('  • Digite a letra da alternativa e aperte Enter.');
  print('  • Pode usar letra maiúscula ou minúscula.');
  print('  • Perguntas mais difíceis valem mais pontos no ranking.');
  print('  • No final, você descobre quantas perguntas acertou.');
  print('');
}

/// Mostra as opções de nível, com a quantidade de perguntas e os pontos.
void mostrarMenuDeNiveis(String nome, List<Pergunta> banco) {
  final faceis = contarPerguntasDoNivel(banco, Nivel.facil);
  final medias = contarPerguntasDoNivel(banco, Nivel.medio);
  final dificeis = contarPerguntasDoNivel(banco, Nivel.dificil);

  print('');
  print(negrito('$nome, escolha o nível da sua missão:'));
  print('');
  print(
      '  1) Fácil    — $faceis perguntas (${Nivel.facil.pontos} pontos cada)');
  print(
      '  2) Médio    — $medias perguntas (${Nivel.medio.pontos} pontos cada)');
  print('  3) Difícil  — $dificeis perguntas '
      '(${Nivel.dificil.pontos} pontos cada)');
  print('  4) Missão completa — todas as ${banco.length} perguntas, '
      'do fácil ao difícil');
  print('');
  print(
      apagado('  As perguntas aparecem em ordem embaralhada a cada partida.'));
  print('');
}

/// Faz uma contagem regressiva antes de começar a rodada.
void contagemRegressiva() {
  print('');
  stdout.write(amarelo('Preparar para a decolagem: '));
  for (var segundo = 3; segundo >= 1; segundo--) {
    stdout.write(amarelo('$segundo... '));
    sleep(const Duration(milliseconds: 400));
  }
  print(verde(negrito('DECOLAR!')));
}

/// Mostra o número da pergunta, o enunciado e as quatro alternativas.
void mostrarPergunta(Pergunta pergunta, int numero, int total) {
  print('');
  mostrarSeparador();
  print(
    negrito(ciano('Pergunta $numero de $total')) +
        apagado('  •  Nível ${pergunta.nivel.nome} '
            '(${pergunta.nivel.pontos} pontos)'),
  );
  print('');
  for (final linha in quebrarTexto(pergunta.enunciado)) {
    print(negrito(linha));
  }
  print('');
  for (var i = 0; i < pergunta.alternativas.length; i++) {
    print('   ${letrasDasAlternativas[i]}) ${pergunta.alternativas[i]}');
  }
  print('');
}

/// Mostra a curiosidade da pergunta, quebrando o texto em várias linhas.
void mostrarCuriosidade(Pergunta pergunta) {
  for (final linha in quebrarTexto('Curiosidade: ${pergunta.curiosidade}')) {
    print(ciano(linha));
  }
}

/// Frases de comemoração para as respostas certas.
const List<String> _elogios = [
  'Na mosca',
  'Mandou bem',
  'Acertou em cheio',
  'Brilhou como uma supernova',
  'Resposta de astronauta',
];

final Random _sorteio = Random();

/// Sorteia uma das frases de comemoração.
String elogioAleatorio() {
  return _elogios[_sorteio.nextInt(_elogios.length)];
}

/// Desenha uma barra com o desempenho: um * para cada acerto e um - para
/// cada erro. Exemplo: 3 acertos em 5 perguntas viram "[***--]".
String barraDeDesempenho(int acertos, int total) {
  return '[${'*' * acertos}${'-' * (total - acertos)}]';
}

/// Mostra a pontuação final e a mensagem de acordo com o desempenho.
void mostrarResultado(Resultado resultado) {
  print('');
  mostrarMoldura(['RESULTADO DA MISSÃO'], cor: magenta);
  print('');
  print('Astronauta: ${negrito(resultado.nome)}');
  print('Nível: ${resultado.modo}');
  final barra = barraDeDesempenho(resultado.acertos, resultado.total);
  print('Desempenho: ${amarelo(barra)}');
  print('');
  print(negrito(
    'Pontuação final: ${resultado.acertos} de ${resultado.total} '
    'perguntas corretas (${resultado.percentual}%)',
  ));
  print('Pontos conquistados: ${resultado.pontos}');
  print('');
  final mensagem = mensagemFinal(
    resultado.nome,
    resultado.acertos,
    resultado.total,
  );
  for (final linha in quebrarTexto(mensagem)) {
    print(verde(linha));
  }
}

/// Encurta textos muito longos (como nomes) para caberem na tabela.
String encurtar(String texto, int tamanhoMaximo) {
  if (texto.length <= tamanhoMaximo) {
    return texto;
  }
  return '${texto.substring(0, tamanhoMaximo - 1)}…';
}

/// Mostra quem tem o recorde atual, para motivar o jogador.
void mostrarRecorde(List<Resultado> ranking) {
  if (ranking.isEmpty) {
    print(apagado('Ainda não há ninguém no ranking. '
        'Que tal ser a primeira pessoa a entrar?'));
    return;
  }
  final melhor = ordenarRanking(ranking).first;
  print(amarelo('Recorde atual: ${melhor.nome}, com ${melhor.pontos} pontos '
      '(${melhor.modo}).'));
}

/// Mostra os melhores resultados em forma de tabela.
///
/// O resultado da partida que acabou de ser jogada ([destaque]) aparece
/// marcado. Se ele não estiver entre os primeiros, a posição é informada.
void mostrarRanking(
  List<Resultado> ranking, {
  Resultado? destaque,
  int quantidade = 5,
}) {
  final ordenado = ordenarRanking(ranking);

  print('');
  mostrarMoldura(['RANKING DOS ASTRONAUTAS'], cor: amarelo);
  print(negrito('  ${'Pos'.padRight(5)}${'Astronauta'.padRight(18)}'
      '${'Nível'.padRight(10)}${'Acertos'.padLeft(7)}${'Pontos'.padLeft(8)}'));

  for (var i = 0; i < ordenado.length && i < quantidade; i++) {
    final resultado = ordenado[i];
    final posicao = '${i + 1}º'.padRight(5);
    final nome = encurtar(resultado.nome, 16).padRight(18);
    final modo = resultado.modo.padRight(10);
    final acertos = '${resultado.acertos}/${resultado.total}'.padLeft(7);
    final pontos = '${resultado.pontos}'.padLeft(8);
    final linha = '  $posicao$nome$modo$acertos$pontos';

    if (identical(resultado, destaque)) {
      print(verde(negrito('$linha  ← você')));
    } else {
      print(linha);
    }
  }

  if (destaque != null) {
    final posicaoDoJogador = ordenado.indexOf(destaque);
    if (posicaoDoJogador >= quantidade) {
      print('');
      print(amarelo('Sua posição nesta partida: ${posicaoDoJogador + 1}º '
          'de ${ordenado.length}. Continue treinando para subir no ranking!'));
    }
  }
}

/// Mensagem de despedida quando o jogador encerra o jogo.
void mostrarDespedida(String nome) {
  print('');
  mostrarSeparador();
  print(ciano('Obrigado por jogar o Quiz Galáctico, $nome!'));
  print(ciano('Até a próxima missão!'));
  print('');
}
