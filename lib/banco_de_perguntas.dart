import 'pergunta.dart';

/// Lista com todas as perguntas do Quiz Galáctico.
///
/// São 15 perguntas: 5 fáceis, 5 médias e 5 difíceis.
/// Para criar uma pergunta nova, basta adicionar mais um `Pergunta(...)`
/// nesta lista: o jogo se ajusta sozinho, sem mexer no resto do código.
const List<Pergunta> bancoDePerguntas = [
  // ----------------------------- NÍVEL FÁCIL -----------------------------
  Pergunta(
    nivel: Nivel.facil,
    enunciado: 'Qual é o maior planeta do Sistema Solar?',
    alternativas: ['Júpiter', 'Saturno', 'Netuno', 'Terra'],
    respostaCorreta: 'A',
    curiosidade:
        'Júpiter é tão grande que caberiam mais de 1.300 planetas Terra dentro dele!',
  ),
  Pergunta(
    nivel: Nivel.facil,
    enunciado: 'Qual planeta é conhecido como "Planeta Vermelho"?',
    alternativas: ['Vênus', 'Mercúrio', 'Marte', 'Urano'],
    respostaCorreta: 'C',
    curiosidade:
        'A cor avermelhada de Marte vem do óxido de ferro (a famosa ferrugem) presente na poeira e nas rochas da sua superfície.',
  ),
  Pergunta(
    nivel: Nivel.facil,
    enunciado: 'Quantos planetas existem no Sistema Solar?',
    alternativas: ['7', '8', '9', '10'],
    respostaCorreta: 'B',
    curiosidade:
        'Até 2006 eram considerados 9 planetas, mas a União Astronômica Internacional reclassificou Plutão como planeta-anão.',
  ),
  Pergunta(
    nivel: Nivel.facil,
    enunciado: 'Qual é a estrela mais próxima da Terra?',
    alternativas: ['O Sol', 'Sirius', 'Proxima Centauri', 'Estrela Polar'],
    respostaCorreta: 'A',
    curiosidade:
        'O Sol também é uma estrela! Depois dele, a mais próxima é Proxima Centauri, a cerca de 4,2 anos-luz de distância.',
  ),
  Pergunta(
    nivel: Nivel.facil,
    enunciado: 'Qual é o nome da galáxia onde fica o Sistema Solar?',
    alternativas: [
      'Andrômeda',
      'Galáxia do Sombreiro',
      'Grande Nuvem de Magalhães',
      'Via Láctea',
    ],
    respostaCorreta: 'D',
    curiosidade:
        'A Via Láctea tem centenas de bilhões de estrelas, e o nosso Sol é apenas uma delas.',
  ),

  // ----------------------------- NÍVEL MÉDIO -----------------------------
  Pergunta(
    nivel: Nivel.medio,
    enunciado: 'Quem foi o primeiro ser humano a pisar na Lua?',
    alternativas: [
      'Buzz Aldrin',
      'Neil Armstrong',
      'Yuri Gagarin',
      'Michael Collins',
    ],
    respostaCorreta: 'B',
    curiosidade:
        'A Apollo 11 pousou na Lua em 20 de julho de 1969. Neil Armstrong desceu primeiro, seguido por Buzz Aldrin, enquanto Michael Collins ficou em órbita.',
  ),
  Pergunta(
    nivel: Nivel.medio,
    enunciado: 'Quem foi o primeiro ser humano a viajar ao espaço?',
    alternativas: [
      'Alan Shepard',
      'John Glenn',
      'Valentina Tereshkova',
      'Yuri Gagarin',
    ],
    respostaCorreta: 'D',
    curiosidade:
        'Em 12 de abril de 1961, o soviético Yuri Gagarin deu uma volta completa ao redor da Terra a bordo da nave Vostok 1.',
  ),
  Pergunta(
    nivel: Nivel.medio,
    enunciado: 'Qual é o planeta mais quente do Sistema Solar?',
    alternativas: ['Mercúrio', 'Marte', 'Vênus', 'Júpiter'],
    respostaCorreta: 'C',
    curiosidade:
        'Mesmo sendo o 2º planeta a partir do Sol, Vênus é o mais quente: sua atmosfera densa, cheia de gás carbônico, causa um efeito estufa extremo e a superfície chega a cerca de 460 °C.',
  ),
  Pergunta(
    nivel: Nivel.medio,
    enunciado:
        'Quanto tempo, aproximadamente, a luz do Sol leva para chegar até a Terra?',
    alternativas: ['8 segundos', '1 minuto', '8 minutos', '8 horas'],
    respostaCorreta: 'C',
    curiosidade:
        'A luz viaja a quase 300 mil km por segundo e percorre os cerca de 150 milhões de km entre o Sol e a Terra em uns 8 minutos e 20 segundos.',
  ),
  Pergunta(
    nivel: Nivel.medio,
    enunciado: 'Quem foi o primeiro astronauta brasileiro a ir ao espaço?',
    alternativas: [
      'Marcos Pontes',
      'Santos-Dumont',
      'César Lattes',
      'Bartolomeu de Gusmão',
    ],
    respostaCorreta: 'A',
    curiosidade:
        'Em 2006, Marcos Pontes foi à Estação Espacial Internacional na Missão Centenário, que homenageou os 100 anos do voo do 14-Bis de Santos-Dumont.',
  ),

  // ---------------------------- NÍVEL DIFÍCIL ----------------------------
  Pergunta(
    nivel: Nivel.dificil,
    enunciado: 'O ano-luz é uma unidade de medida de quê?',
    alternativas: ['Tempo', 'Distância', 'Velocidade', 'Brilho das estrelas'],
    respostaCorreta: 'B',
    curiosidade:
        'Apesar do nome, o ano-luz mede distância: é o quanto a luz percorre em um ano, cerca de 9,46 trilhões de quilômetros!',
  ),
  Pergunta(
    nivel: Nivel.dificil,
    enunciado:
        'Em qual planeta fica o Monte Olimpo, o maior vulcão conhecido do Sistema Solar?',
    alternativas: ['Vênus', 'Terra', 'Mercúrio', 'Marte'],
    respostaCorreta: 'D',
    curiosidade:
        'O Monte Olimpo tem mais de 20 km de altura, mais que o dobro do Monte Everest, e cerca de 600 km de largura.',
  ),
  Pergunta(
    nivel: Nivel.dificil,
    enunciado:
        'Qual planeta demora mais para dar uma volta em torno de si mesmo do que para dar uma volta completa ao redor do Sol?',
    alternativas: ['Mercúrio', 'Vênus', 'Marte', 'Netuno'],
    respostaCorreta: 'B',
    curiosidade:
        'Vênus leva cerca de 243 dias terrestres para girar uma vez em torno do próprio eixo, mas completa a volta ao redor do Sol em cerca de 225 dias. E ainda gira ao contrário da maioria dos planetas!',
  ),
  Pergunta(
    nivel: Nivel.dificil,
    enunciado:
        'Qual foi o primeiro satélite artificial colocado em órbita da Terra?',
    alternativas: ['Explorer 1', 'Hubble', 'Sputnik 1', 'Vanguard 1'],
    respostaCorreta: 'C',
    curiosidade:
        'O Sputnik 1 foi lançado pela União Soviética em 4 de outubro de 1957. Era uma esfera de metal de 58 cm que transmitia "bipes" de rádio.',
  ),
  Pergunta(
    nivel: Nivel.dificil,
    enunciado:
        'Qual planeta gira "deitado", com o eixo de rotação quase paralelo ao plano da sua órbita?',
    alternativas: ['Urano', 'Saturno', 'Netuno', 'Júpiter'],
    respostaCorreta: 'A',
    curiosidade:
        'O eixo de Urano é inclinado cerca de 98°. Por isso, cada polo passa cerca de 42 anos seguidos iluminado pelo Sol e depois 42 anos no escuro.',
  ),
];
