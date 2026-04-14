object PatternMatchingExample {

  // Definición de un sealed trait y sus casos para pattern matching
  sealed trait Forma
  case class Circulo(radio: Double) extends Forma
  case class Rectangulo(ancho: Double, alto: Double) extends Forma
  case class Triangulo(base: Double, altura: Double) extends Forma

  /**
   * Función que usa pattern matching para calcular el área de una forma
   */
  def calcularArea(forma: Forma): Double = forma match {
    case Circulo(radio) => math.Pi * radio * radio
    case Rectangulo(ancho, alto) => ancho * alto
    case Triangulo(base, altura) => (base * altura) / 2.0
  }

  /**
   * Función que usa pattern matching para describir una forma
   */
  def describirForma(forma: Forma): String = forma match {
    case Circulo(radio) => s"Un círculo con radio $radio"
    case Rectangulo(ancho, alto) => s"Un rectángulo de $ancho x $alto"
    case Triangulo(base, altura) => s"Un triángulo con base $base y altura $altura"
  }

  /**
   * Función que usa pattern matching con valores primitivos
   */
  def clasificarNumero(num: Int): String = num match {
    case n if n < 0 => "Negativo"
    case 0 => "Cero"
    case n if n > 0 && n < 10 => "Un dígito positivo"
    case n if n >= 10 && n < 100 => "Dos dígitos"
    case _ => "Más de dos dígitos"
  }

  def main(args: Array[String]): Unit = {
    val formas: List[Forma] = List(
      Circulo(5.0),
      Rectangulo(4.0, 6.0),
      Triangulo(3.0, 7.0)
    )

    println("=== Ejemplo de Pattern Matching en Scala ===\n")

    formas.foreach { forma =>
      println(describirForma(forma))
      println(s"Área: ${calcularArea(forma)}%.2f")
      println()
    }

    // Ejemplo con números
    val numeros = List(-5, 0, 7, 42, 150)
    println("=== Clasificación de Números ===\n")
    numeros.foreach { num =>
      println(s"$num: ${clasificarNumero(num)}")
    }
  }
}
