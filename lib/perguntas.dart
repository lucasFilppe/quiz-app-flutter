class Perguntas {
  // O modificador 'final' indica que essas propriedades são imutáveis após a inicialização.
  // Uma vez que o objeto for criado com uma pergunta e resposta, esses valores não mudam mais.
  // É o equivalente lógico a declarar variáveis com 'const' no JavaScript.
  final String questoes;
  final bool respostas;

  // Construtor da classe.
  // As chaves {} ao redor dos parâmetros criam "parâmetros nomeados" (named parameters).
  // O modificador 'required' garante que a tipagem estrita seja respeitada e
  // impede que o objeto seja instanciado sem que esses dados sejam fornecidos.
  Perguntas({required String q, required bool r})
  // A sintaxe após os dois pontos (:) é a "Initializer List" (Lista de Inicialização).
  // Ela atribui os valores recebidos 'q' e 'r' às propriedades 'questoes' e 'respostas'
  // no momento exato em que a memória está sendo alocada, antes do corpo do construtor rodar.
      : questoes = q,
        respostas = r;
}