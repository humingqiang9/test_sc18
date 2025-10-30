class Pessoa {
  String nome;
  int idade;
  String? cidade; // campo opcional

  // Construtor padrão
  Pessoa(this.nome, this.idade, [this.cidade]);

  // Construtor nomeado
  Pessoa.comCidade(this.nome, this.idade, this.cidade);

  // Outro construtor nomeado
  Pessoa.anonimo(this.idade) : nome = "Anônimo", cidade = "Desconhecida";

  @override
  String toString() {
    return "Pessoa(nome: $nome, idade: $idade, cidade: $cidade)";
  }
}

void main() {
  // Usando o construtor nomeado
  var pessoa1 = Pessoa.comCidade("João", 30, "São Paulo");
  print(pessoa1);

  // Usando o construtor padrão
  var pessoa2 = Pessoa("Maria", 25);
  print(pessoa2);

  // Usando outro construtor nomeado
  var pessoa3 = Pessoa.anonimo(20);
  print(pessoa3);
}