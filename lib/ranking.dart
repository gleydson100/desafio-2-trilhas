import 'dart:io';

import 'resultado.dart';

/// Arquivo onde o ranking fica salvo, na pasta em que o jogo é executado.
const String arquivoDoRanking = 'ranking.txt';

/// Transforma um resultado em uma linha de texto para salvar no arquivo.
///
/// Formato da linha: `nome;nível;acertos;total;pontos`
String resultadoParaLinha(Resultado resultado) {
  // O ";" separa as informações, então ele não pode aparecer no nome.
  final nome = resultado.nome.replaceAll(';', ',');
  return '$nome;${resultado.modo};${resultado.acertos};'
      '${resultado.total};${resultado.pontos}';
}

/// Transforma uma linha do arquivo de volta em um resultado.
///
/// Retorna `null` se a linha estiver vazia ou em um formato inválido.
Resultado? linhaParaResultado(String linha) {
  final partes = linha.split(';');
  if (partes.length != 5) {
    return null;
  }

  final nome = partes[0].trim();
  final acertos = int.tryParse(partes[2]);
  final total = int.tryParse(partes[3]);
  final pontos = int.tryParse(partes[4]);

  if (nome.isEmpty || acertos == null || total == null || pontos == null) {
    return null;
  }

  return Resultado(
    nome: nome,
    modo: partes[1],
    acertos: acertos,
    total: total,
    pontos: pontos,
  );
}

/// Lê o ranking salvo no arquivo.
///
/// Na primeira vez que o jogo roda o arquivo ainda não existe, então o
/// ranking começa vazio. Linhas com formato inválido são ignoradas.
List<Resultado> carregarRanking({String caminho = arquivoDoRanking}) {
  final ranking = <Resultado>[];
  final arquivo = File(caminho);

  try {
    if (!arquivo.existsSync()) {
      return ranking;
    }
    for (final linha in arquivo.readAsLinesSync()) {
      final resultado = linhaParaResultado(linha);
      if (resultado != null) {
        ranking.add(resultado);
      }
    }
  } on Exception {
    // Se o arquivo não puder ser lido, o jogo continua com o que conseguiu.
  }
  return ranking;
}

/// Acrescenta um resultado no final do arquivo do ranking.
///
/// Retorna `false` se não for possível salvar (por exemplo, numa pasta
/// sem permissão de escrita). Nesse caso o jogo continua normalmente.
bool salvarNoRanking(Resultado resultado, {String caminho = arquivoDoRanking}) {
  try {
    File(caminho).writeAsStringSync(
      '${resultadoParaLinha(resultado)}\n',
      mode: FileMode.append,
    );
    return true;
  } on Exception {
    return false;
  }
}

/// Devolve uma cópia do ranking em ordem: quem fez mais pontos fica na
/// frente. Em caso de empate, ganha quem teve a maior porcentagem de acertos.
List<Resultado> ordenarRanking(List<Resultado> ranking) {
  final ordenado = List<Resultado>.of(ranking);

  ordenado.sort((a, b) {
    if (a.pontos != b.pontos) {
      return b.pontos.compareTo(a.pontos);
    }
    return b.percentual.compareTo(a.percentual);
  });
  return ordenado;
}
