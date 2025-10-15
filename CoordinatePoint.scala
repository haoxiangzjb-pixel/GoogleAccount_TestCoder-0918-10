import java.io.{File, PrintWriter}
import scala.util.Random

// Define a case class for a coordinate point
case class CoordinatePoint(x: Double, y: Double) {
  override def toString: String = s"CoordinatePoint($x, $y)"
}

object CoordinatePointApp extends App {
  // Create an instance of the coordinate point
  val point = CoordinatePoint(3.5, 7.2)
  
  // Generate a random filename
  val random = new Random()
  val randomFileName = s"coordinate_point_${random.nextInt(10000)}.txt"
  
  // Write the coordinate point to the randomly named file
  val writer = new PrintWriter(new File(randomFileName))
  writer.write(point.toString)
  writer.close()
  
  println(s"Coordinate point $point saved to file: $randomFileName")
}