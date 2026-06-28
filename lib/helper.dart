// Importa o arquivo onde a estrutura dos dados (a classe Perguntas) foi definida.
import 'package:quizapp_estrutura_inicial/perguntas.dart';

class Helper {
  // O underline (_) antes do nome da variável é um conceito fundamental no Dart!
  // Ele atua como um modificador de acesso, tornando a variável PRIVADA.
  // Isso significa que '_numeroQuestaoAtual' só pode ser lida ou alterada de dentro
  // desta própria classe Helper. Isso protege o controle de estado da sua aplicação (Encapsulamento).
  int _numeroQuestaoAtual = 0;

  // Aqui declaramos uma Lista fortemente tipada para conter apenas objetos do tipo 'Perguntas'.
  // O uso do '_' novamente mantém a base de dados do quiz privada, impedindo que
  // outros arquivos injetem ou deletem perguntas acidentalmente.
  List<Perguntas> _bancoDePerguntas = [
    Perguntas(q: 'O metrô é um dos meios de transporte mais seguros do mundo.', r: true),
    Perguntas(q: 'A culinária brasileira é uma das melhores do mundo.', r: true),
    Perguntas(q: 'Vacas podem voar, assim como peixes utilizam os pés para andar.', r: false),
    Perguntas(q: 'A maioria dos peixes podem viver fora da água.', r: false),
    Perguntas(q: 'A lâmpada foi inventada por um brasileiro.', r: false),
    Perguntas(q: 'É possível utilizar a carteira de habilitação de carro para dirigir um avião.', r: false),
    Perguntas(q: 'O Brasil possui 26 estados e 1 Distrito Federal.', r: true),
    Perguntas(q: 'Bitcoin é o nome dado a uma das moedas virtuais mais famosas.', r: true),
    //Perguntas(q: '1 minuto equivale a 60 segundos.', r: true),
    //Perguntas(q: '1 segundo equivale a 200 milissegundos.', r: false),
    //Perguntas(q: 'O Burj Khalifa, em Dubai, é considerado o maior prédio do mundo.', r: true),
    //Perguntas(q: 'Ler após uma refeição prejudica a visão humana.', r: false),
    //Perguntas(q: 'O cartão de crédito pode ser considerado uma moeda virtual.', r: false),
  ];

  // O tipo 'void' indica que este método executa uma ação (um efeito colateral),
  // mas não retorna nenhum valor para quem o chamou.
  void proximaPergunta(){
    // Esta estrutura condicional é uma rede de segurança crítica para acessar a memória.
    // Como os índices de arrays/listas começam em 0, o último elemento viável está na
    // posição (tamanho da lista - 1).
    // Esse 'if' previne o erro de "Index Out of Bounds", garantindo que o contador
    // nunca ultrapasse o número de perguntas disponíveis.
    if(_numeroQuestaoAtual < _bancoDePerguntas.length - 1) {
      _numeroQuestaoAtual++;
    }
  }

  // Este método retorna uma String (o texto da pergunta).
  // Como '_bancoDePerguntas' e '_numeroQuestaoAtual' são privados, criamos este método
  // público (sem o underline) para servir como uma "ponte de leitura" (um Getter).
  String obterQuestoes(){
    return _bancoDePerguntas[_numeroQuestaoAtual].questoes;
  }

  // Este método retorna um booleano (true ou false).
  // Segue a mesma lógica do método acima, permitindo que a interface gráfica
  // consulte a resposta correta da pergunta atual de forma segura.
  bool obterRespostaCorreta(){
    return _bancoDePerguntas[_numeroQuestaoAtual].respostas;
  }

  // Retorna 'true' se a pergunta atual for a última da lista
  bool jogoTerminou() {
    return _numeroQuestaoAtual >= _bancoDePerguntas.length - 1;
  }

  // Reseta o contador para voltar à primeira pergunta
  void reiniciarQuiz() {
    _numeroQuestaoAtual = 0;
  }
}