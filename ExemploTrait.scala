/**
 * Um exemplo de trait Scala com métodos abstratos e concretos
 */
trait ExemploTrait {
  // Método abstrato - deve ser implementado pelas classes que estendem este trait
  def metodoAbstrato(): String
  
  // Método concreto - já tem implementação
  def metodoConcreto(): String = {
    "Este é um método concreto com implementação padrão"
  }
  
  // Outro método abstrato
  def calcular(valor: Int): Int
  
  // Outro método concreto
  def imprimirMensagem(mensagem: String): Unit = {
    println(s"Mensagem: $mensagem")
  }
}

// Exemplo de classe que implementa o trait
class ExemploClasse extends ExemploTrait {
  def metodoAbstrato(): String = {
    "Implementação do método abstrato na classe concreta"
  }
  
  def calcular(valor: Int): Int = {
    valor * 2
  }
}