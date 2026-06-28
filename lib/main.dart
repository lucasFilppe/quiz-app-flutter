import 'package:flutter/material.dart';
import 'package:quizapp_estrutura_inicial/botao.dart';
import 'package:quizapp_estrutura_inicial/helper.dart';

// Instanciamos o 'Helper' globalmente para este arquivo.
// Isso permite que qualquer widget aqui dentro tenha acesso à lógica do quiz.
Helper helper = Helper();

// Ponto de entrada do app. O '=>' (arrow function) é uma sintaxe curta para retornar o runApp.
void main() => runApp(QuizApp());

// StatelessWidget: É um componente visual "bobo" ou estático.
// Ele é renderizado uma vez e não guarda estado próprio.
// Excelente para a casca do app (rotas, temas, estrutura principal).
class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // SafeArea garante que a interface não fique escondida atrás
        // do notch do celular ou da barra de navegação inferior.
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child:
                QuizPage(), // Aqui chamamos o widget que realmente vai interagir com o usuário.
          ),
        ),
      ),
    );
  }
}

// StatefulWidget: É um componente que pode mudar de aparência durante a execução.
// Sempre que houver interação (como clicar num botão) que altere a tela, usamos ele.
class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

// A classe com o '_' é o "Estado" do widget. É ela que persiste os dados
// na memória enquanto a tela está ativa.
class _QuizPageState extends State<QuizPage> {
  // Lista que vai guardar os ícones de certo/errado na parte inferior da tela.
  List<Icon> marcadorDePontos = [];

  // Função que confere a resposta e gerencia o fluxo de fim de jogo
  void conferirResposta(bool respostaSelecionadaPeloUsuario) {
    bool respostaCerta = helper.obterRespostaCorreta();

    // 1. Verificamos se o jogo chegou ao fim utilizando o método do Helper
    if (helper.jogoTerminou() == true) {
      // Adicionamos o último ícone na tela antes de disparar o alerta
      setState(() {
        if (respostaCerta == respostaSelecionadaPeloUsuario) {
          marcadorDePontos.add(Icon(Icons.check, color: Colors.green));
        } else {
          marcadorDePontos.add(Icon(Icons.close, color: Colors.red));
        }
      });

      // showDialog: Abre o alerta (Modal/Popup) sobrepondo a tela
      showDialog(
        context: context,
        barrierDismissible: false, // Impede de fechar clicando fora da caixa
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Quiz Finalizado!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text('Você respondeu a todas as perguntas.'),
            actions: <Widget>[
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.deepPurple,
                ),
                child:
                    Text('Jogar Novamente', style: TextStyle(fontSize: 18.0)),
                onPressed: () {
                  // Limpa a tela e reseta o jogo
                  setState(() {
                    helper.reiniciarQuiz();
                    marcadorDePontos.clear();
                  });
                  Navigator.of(context).pop(); // Fecha o alerta
                },
              ),
            ],
          );
        },
      );
    } else {
      // 2. Se NÃO for a última pergunta, acumula o ponto e avança
      setState(() {
        if (respostaCerta == respostaSelecionadaPeloUsuario) {
          marcadorDePontos.add(Icon(Icons.check, color: Colors.green));
        } else {
          marcadorDePontos.add(Icon(Icons.close, color: Colors.red));
        }

        helper.proximaPergunta();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // O método build é chamado toda vez que a tela precisa ser redesenhada.
    return Column(
      // mainAxisAlignment e crossAxisAlignment funcionam exatamente como o Flexbox do CSS.
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        MeuBotaoPersonalizado(
            textoDoBotao:
                'confirmar'), // Componente customizado (modularizado) importado de botao.dart

        // Expanded: Faz o widget filho ocupar todo o espaço disponível restante na tela.
        // O flex: 5 diz que esta área da pergunta deve ser 5 vezes maior que as áreas dos botões.
        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                // Aqui a mágica da separação de código acontece!
                // O widget não sabe qual é a pergunta, ele apenas pede a String para o Helper.
                helper.obterQuestoes(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25.0,
                ),
              ),
            ),
          ),
        ),

        // Botão VERDADEIRO
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                conferirResposta(true);
              },
              child: Text(
                'Verdadeiro',
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
            ),
          ),
        ),

        // Botão FALSO
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                conferirResposta(false);
              },
              child: Text(
                'falso', // Dica: padronize para 'Falso' com letra maiúscula na UI.
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
            ),
          ),
        ),

        // Linha inferior que vai exibir a pontuação do usuário.
        Row(
          children: marcadorDePontos,
        )
      ],
    );
  }
}

/*
pergunta1: 'O metrô é um dos meios de transporte mais seguros do mundo', verdadeiro,
pergunta2: 'A culinária brasileira é uma das melhores do mundo.', verdadeiro,
pergunta3: 'Vacas podem voar, assim como peixes utilizam os pés para andar.', falso,
*/
