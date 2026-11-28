import 'dart:io';

import 'banco_de_perguntas.dart';
import 'pergunta.dart';
import 'regras.dart';
import 'tela.dart';

/// Mostra uma [mensagem] e lê o que o jogador digitar com
/// `stdin.readLineSync()`.
///
/// Se a entrada for encerrada (Ctrl+D no Linux/macOS ou Ctrl+Z no Windows),
/// o jogo termina de forma amigável em vez de ficar travado.
String lerLinha(String mensagem) {
  stdout.write(mensagem);
  final linha = stdin.readLineSync();

  if (linha == null) {
    print('');
    print(amarelo('Entrada encerrada. Até a próxima missão!'));
    exit(0);
  }
  return linha;
}

/// Pergunta o nome do jogador e repete enquanto o nome estiver em branco.
String lerNome() {
  while (true) {
    final nome = lerLinha(negrito('Qual é o seu nome, astronauta? ')).trim();

    if (nome.isNotEmpty) {
      return nome;
    }
    print(amarelo(
        'O nome não pode ficar em branco. Digite seu nome para começar.'));
  }
}

/// Lê a resposta de uma pergunta e só aceita A, B, C ou D
/// (maiúsculas ou minúsculas). Se o jogador digitar outra coisa ou só
/// apertar Enter, uma nova resposta é pedida.
String lerAlternativa(String nome) {
  while (true) {
    final entrada = lerLinha(negrito('Sua resposta (A, B, C ou D): '));
    final resposta = normalizarResposta(entrada);

    if (resposta != null) {
      return resposta;
    }

    if (entrada.trim().isEmpty) {
      print(amarelo('Você apertou Enter sem responder, $nome. '
          'Digite A, B, C ou D.'));
    } else {
      print(amarelo('"${entrada.trim()}" não é uma alternativa válida, $nome. '
          'Digite A, B, C ou D.'));
    }
  }
}

/// Mostra o menu de níveis e devolve o nível escolhido pelo jogador.
///
/// Devolve `null` quando o jogador escolhe a missão completa,
/// que tem as perguntas de todos os níveis.
Nivel? escolherNivel(String nome) {
  mostrarMenuDeNiveis(nome, bancoDePerguntas);

  while (true) {
    final opcao =
        lerLinha(negrito('Digite o número da opção (1 a 4): ')).trim();

    switch (opcao) {
      case '1':
        return Nivel.facil;
      case '2':
        return Nivel.medio;
      case '3':
        return Nivel.dificil;
      case '4':
        return null;
      default:
        print(amarelo('Opção inválida, $nome. Digite 1, 2, 3 ou 4.'));
    }
  }
}

/// Faz uma pergunta de sim ou não. Aceita S, SIM, N, NÃO ou NAO
/// (maiúsculas ou minúsculas) e repete até receber uma resposta válida.
bool perguntarSimOuNao(String mensagem) {
  while (true) {
    final resposta = lerLinha(negrito(mensagem)).trim().toUpperCase();

    if (resposta == 'S' || resposta == 'SIM') {
      return true;
    } else if (resposta == 'N' || resposta == 'NAO' || resposta == 'NÃO') {
      return false;
    }
    print(amarelo('Responda com S (sim) ou N (não).'));
  }
}
