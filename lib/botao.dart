import 'package:flutter/material.dart';

// Criamos nossa própria classe que herda as características de um Widget do Flutter
class MeuBotaoPersonalizado extends StatelessWidget {

  // Atributos do nosso botão
  final String textoDoBotao;
  final Color corDoBotao;

  // Construtor
  MeuBotaoPersonalizado({
    required this.textoDoBotao,
    this.corDoBotao = Colors.blue, // Azul é a cor padrão se nenhuma for passada
  });

  // Método build: É aqui que dizemos ao Flutter como desenhar este objeto
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: corDoBotao),
      onPressed: () {
        print('Botão clicado!');
      },
      child: Text(textoDoBotao),
    );
  }
}