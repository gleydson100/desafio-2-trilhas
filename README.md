# Quiz Galáctico

> **Desafio 2 — Fazendo meu Quiz com Dart**  
> Jogo interativo de perguntas e respostas sobre astronomia e exploração espacial executado diretamente no terminal.

![Dart SDK](https://img.shields.io/badge/Dart-%3E%3D3.0.0-0175C2?style=flat-square&logo=dart&logoColor=white)
![Testes](https://img.shields.io/badge/Testes-35%20automatizados-2EA44F?style=flat-square)
![Trilha](https://img.shields.io/badge/Trilha-Desenvolvimento%20Mobile-4B5563?style=flat-square)
![Interface](https://img.shields.io/badge/Interface-CLI%20%2F%20Terminal-1F2937?style=flat-square)

| Campo | Informação |
| :--- | :--- |
| **Aluno** | Gleydson Conceição Silva |
| **Trilha** | Desenvolvimento Mobile |
| **Modalidade** | Individual |
| **Repositório** | [gleydson100/desafio-2-trilhas](https://github.com/gleydson100/desafio-2-trilhas) |

---

## Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Demonstração no Terminal](#demonstração-no-terminal)
- [Como Executar](#como-executar)
- [Funcionalidades](#funcionalidades)
- [Arquitetura e Código](#arquitetura-e-código)
- [Conceitos de Dart Utilizados](#conceitos-de-dart-utilizados)
- [Testes e Qualidade](#testes-e-qualidade)
- [Uso de Inteligência Artificial](#uso-de-inteligência-artificial)

---

## Sobre o Projeto

O **Quiz Galáctico** é um jogo de perguntas e respostas sobre **astronomia e exploração espacial** desenvolvido em Dart para execução no terminal. Ao iniciar uma partida, o jogador informa seu nome, escolhe o nível da missão e responde questões sobre planetas, estrelas, galáxias e a história da corrida espacial.

A cada resposta, o programa fornece retorno imediato — indicando acerto ou exibindo a alternativa correta em caso de erro — acompanhado de uma curiosidade sobre o tema. Ao término da partida, são apresentados a pontuação final, uma mensagem personalizada conforme o desempenho e o ranking atualizado dos jogadores.

> **Tema escolhido:** Astronomia e exploração espacial — um assunto repleto de fatos surpreendentes que permite estruturar perguntas de forma natural em níveis progressivos de dificuldade.

### Estrutura de Níveis e Pontuação

O banco de questões reúne **15 perguntas**, distribuídas igualmente em três níveis:

| Nível | Quantidade de Perguntas | Pontos por Acerto | Pontuação Máxima |
| :--- | :---: | :---: | :---: |
| **Fácil** | 5 | 10 | 50 |
| **Médio** | 5 | 20 | 100 |
| **Difícil** | 5 | 30 | 150 |
| **Missão Completa** | 15 *(Fácil ao Difícil)* | 10 / 20 / 30 | 300 |

---

## Demonstração no Terminal

### Exemplo de pergunta e acerto

Trecho de uma partida (a entrada digitada pelo jogador aparece logo após `Sua resposta`):

```text
────────────────────────────────────────────────────────────
Pergunta 4 de 5  •  Nível Fácil (10 pontos)

Qual é o maior planeta do Sistema Solar?

   A) Júpiter
   B) Saturno
   C) Netuno
   D) Terra

Sua resposta (A, B, C ou D): a
Mandou bem, Ana! Resposta correta. (+10 pontos)
Curiosidade: Júpiter é tão grande que caberiam mais de 1.300
planetas Terra dentro dele!
Placar: 3 de 4
```

### Validação de entradas inválidas e feedback de erro

```text
Qual planeta é conhecido como "Planeta Vermelho"?

   A) Vênus
   B) Mercúrio
   C) Marte
   D) Urano

Sua resposta (A, B, C ou D):
Você apertou Enter sem responder, Ana. Digite A, B, C ou D.
Sua resposta (A, B, C ou D): e
"e" não é uma alternativa válida, Ana. Digite A, B, C ou D.
Sua resposta (A, B, C ou D): D
Resposta incorreta, Ana.
   A alternativa correta era: C) Marte
Curiosidade: A cor avermelhada de Marte vem do óxido de
ferro (a famosa ferrugem) presente na poeira e nas rochas da
sua superfície.
```

### Tela final e ranking

```text
╔══════════════════════════════════════════════════════════╗
║                   RESULTADO DA MISSÃO                    ║
╚══════════════════════════════════════════════════════════╝

Astronauta: Ana
Nível: Fácil
Desempenho: [***--]

Pontuação final: 3 de 5 perguntas corretas (60%)
Pontos conquistados: 30

Bom voo, Ana! Ainda há muitas galáxias para explorar.

╔══════════════════════════════════════════════════════════╗
║                 RANKING DOS ASTRONAUTAS                  ║
╚══════════════════════════════════════════════════════════╝
  Pos  Astronauta        Nível     Acertos  Pontos
  1º   Ana               Fácil         3/5      30  ← você

Ana, quer jogar novamente? (S/N): n
```

---

## Como Executar

### Pré-requisitos

- [Dart SDK](https://dart.dev/get-dart) versão **3.0** ou superior (compatível até o Dart 3.14).

### Executando o jogo

Clone o repositório, acesse a pasta do projeto e execute o comando `dart run`:

```bash
git clone https://github.com/gleydson100/desafio-2-trilhas.git
cd desafio-2-trilhas
dart run
```

> **Nota para usuários do VS Code:** execute o comando `dart run` diretamente no terminal integrado dentro da pasta do projeto. O botão *Run/Debug* utiliza o *Debug Console*, que não oferece suporte à leitura interativa do teclado.

### Executando os testes automatizados

```bash
dart test
```

---

## Funcionalidades

### Requisitos Obrigatórios

- **Apresentação inicial:** nome do quiz, mensagem de boas-vindas e explicação das regras.
- **Identificação do jogador:** solicitação e validação do nome (entradas em branco são recusadas), utilizado em todas as mensagens da partida.
- **Banco em lista com repetição:** 15 perguntas armazenadas em lista e percorridas uma a uma por meio de um laço `for`.
- **Alternativas padronizadas:** quatro opções por pergunta (`A`, `B`, `C` e `D`), com apenas uma resposta correta.
- **Leitura e normalização de entrada:** uso de `stdin.readLineSync()` com aceitação de letras maiúsculas e minúsculas.
- **Tratamento de entradas inválidas:** nova solicitação automática quando o jogador digita opções inexistentes ou apenas pressiona `Enter`.
- **Feedback imediato:** confirmação em caso de acerto e exibição da alternativa correta em caso de erro.
- **Resumo de desempenho:** pontuação final no formato `"4 de 5 perguntas corretas"` acompanhada de mensagem proporcional ao resultado.

### Funcionalidades Extras

- **Embaralhamento dinâmico:** ordem das perguntas sorteada a cada nova partida.
- **Níveis de dificuldade:** modos *Fácil*, *Médio*, *Difícil* e *Missão Completa* (todas as 15 perguntas em ordem crescente de dificuldade).
- **Replay contínuo:** possibilidade de jogar novamente sem precisar reiniciar o programa.
- **Ranking persistente:** histórico de jogadores salvo localmente no arquivo `ranking.txt` e ordenado por pontuação.
- **Experiência no terminal:** curiosidades educativas após cada resposta, placar parcial e estilização limpa com cores ANSI.

---

## Arquitetura e Código

### Organização do Projeto

O projeto foi inicializado com `dart create` e mantém a estrutura idiomática do Dart, separando ponto de entrada, regras de negócio, interface de terminal e testes:

```text
desafio-2-trilhas/
├── bin/
│   └── quiz_galactico.dart      # Ponto de entrada: função main() e laço principal
├── lib/
│   ├── quiz_galactico.dart      # Arquivo barril que exporta os módulos da pasta lib
│   ├── pergunta.dart            # Modelo Pergunta e enum Nivel
│   ├── banco_de_perguntas.dart  # Lista com as 15 perguntas e curiosidades
│   ├── regras.dart              # Validação, verificação, porcentagem e mensagem final
│   ├── entrada.dart             # Leitura e validação de entradas via stdin.readLineSync()
│   ├── tela.dart                # Formatação visual, cores, banner, perguntas e ranking
│   ├── resultado.dart           # Modelo Resultado (nome, nível, acertos e pontos)
│   └── ranking.dart             # Persistência, leitura e ordenação do ranking
├── test/
│   └── quiz_galactico_test.dart # Suíte com 35 testes automatizados
├── analysis_options.yaml        # Regras de análise estática (lints)
├── pubspec.yaml                 # Metadados e configuração de dependências
├── CHANGELOG.md                 # Histórico de versões
└── README.md                    # Documentação do projeto
```

### O Laço Principal

As questões ficam centralizadas na lista `bancoDePerguntas` e são conduzidas dinamicamente pelo laço abaixo em `bin/quiz_galactico.dart`:

```dart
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
```

> **Extensibilidade:** para adicionar novas perguntas ao jogo, basta inserir novos itens na lista `bancoDePerguntas` sem necessidade de alterar o fluxo principal.

---

## Conceitos de Dart Utilizados

| Conceito | Aplicação no Projeto |
| :--- | :--- |
| **Listas (`List`)** | Armazenamento do banco de perguntas, alternativas, frases de elogio e registros do ranking. |
| **Estruturas de repetição** | `for` para percorrer perguntas e alternativas; `while` para validar entradas; `do-while` para controle de replay. |
| **Condicionais** | `if / else` para validação e mensagens de desempenho; `switch` para seleção do nível de dificuldade. |
| **Funções** | Modularização com parâmetros posicionais, nomeados e retornos tipados (`normalizarResposta`, `mensagemFinal`, `selecionarPerguntas`). |
| **Classes e `enum`** | Modelagem de domínio com `Pergunta`, `Resultado` e `Nivel`. |
| **Null Safety** | Uso seguro de tipos anuláveis (`String?`, `Nivel?`) na leitura de entradas e filtros. |
| **Bibliotecas padrão** | `dart:io` (entrada/saída no terminal e gravação de arquivo) e `dart:math` (embaralhamento e sorteio). |

---

## Testes e Qualidade

### Checklist de Validação do Desafio

- [x] Todas as perguntas e alternativas são exibidas corretamente.
- [x] O programa identifica respostas certas e erradas com precisão.
- [x] Respostas incorretas exibem imediatamente a alternativa correta.
- [x] Letras maiúsculas e minúsculas são aceitas (`a`, `A`).
- [x] Respostas inválidas (`e`, `1`, `ab`) e `Enter` vazio solicitam nova entrada.
- [x] A pontuação final corresponde exatamente à quantidade de acertos.

### Testes Automatizados e Análise Estática

Além dos testes manuais em todos os níveis, o projeto conta com **35 testes automatizados** (`dart test`) cobrindo validação de respostas, cálculo de pontuação, mensagens finais, integridade do banco de perguntas, embaralhamento e ordenação do ranking, bem como verificação sem alertas pelo `dart analyze`.

---

## Uso de Inteligência Artificial

Utilizei uma ferramenta de Inteligência Artificial apenas como **apoio auxiliar** durante o desenvolvimento do **Quiz Galáctico**, mantendo sob minha responsabilidade a definição do tema, a lógica do jogo, a organização do projeto e a versão final dos arquivos.

- **Como a IA auxiliou:** no esclarecimento de dúvidas pontuais sobre sintaxe e boas práticas em Dart (como leitura com `stdin.readLineSync()`, tratamento de entradas inválidas e gravação de arquivo), sugestões para modularizar o projeto entre `bin/`, `lib/` e `test/`, além de revisão ortográfica e apoio na criação de casos de teste.
- **O que foi desenvolvido e adaptado:** a escolha do tema de astronomia e exploração espacial, a definição dos três níveis de dificuldade e das pontuações, o conteúdo das perguntas e curiosidades, o layout limpo no terminal (sem emojis), o sistema de ranking local e o versionamento no repositório do GitHub.
- **Como o resultado foi verificado:** revisei todos os arquivos, executei `dart analyze` (sem avisos ou erros), rodei os 35 testes automáticos com `dart test` e joguei partidas completas em todos os níveis, conferindo respostas certas e erradas, entradas em maiúsculas/minúsculas, entradas vazias ou inválidas e o cálculo final da pontuação.