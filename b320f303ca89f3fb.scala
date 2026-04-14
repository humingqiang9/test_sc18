object PatternMatchingExample {

  // Define una sellada trait para representar formas geométricas
  sealed trait Shape
  
  case class Circle(radius: Double) extends Shape
  case class Rectangle(width: Double, height: Double) extends Shape
  case class Triangle(base: Double, height: Double) extends Shape

  // Función que usa pattern matching para calcular el área de una forma
  def calculateArea(shape: Shape): Double = shape match {
    case Circle(r) => math.Pi * r * r
    case Rectangle(w, h) => w * h
    case Triangle(b, h) => (b * h) / 2
  }

  // Función que usa pattern matching para describir la forma
  def describeShape(shape: Shape): String = shape match {
    case Circle(r) => s"Un círculo con radio $r"
    case Rectangle(w, h) => s"Un rectángulo de $w x $h"
    case Triangle(b, h) => s"Un triángulo con base $b y altura $h"
    case _ => "Una forma desconocida"
  }

  def main(args: Array[String]): Unit = {
    val shapes = List(
      Circle(5.0),
      Rectangle(4.0, 6.0),
      Triangle(3.0, 8.0)
    )

    shapes.foreach { shape =>
      println(describeShape(shape))
      println(s"Área: ${calculateArea(shape)}")
      println()
    }
  }
}
