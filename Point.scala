// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一些坐标点实例
  val point1 = Point(3.0, 4.0)
  val point2 = Point(-1.5, 2.7)
  val point3 = Point(0.0, 0.0)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
  println(s"Point 3: $point3")
  
  // 演示样例类的特性
  println(s"Point 1 copy with x=5: ${point1.copy(x = 5.0)}")
  println(s"Are point1 and point2 equal? ${point1 == point2}")
}