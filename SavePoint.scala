import scala.util.Random
import java.io.PrintWriter
import java.io.File

// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object SavePoint {
  def main(args: Array[String]): Unit = {
    // 创建一个坐标点实例
    val point = Point(3.5, 7.2)
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = s"/workspace/$randomFileName.txt"
    
    // 将坐标点信息写入文件
    val writer = new PrintWriter(new File(filePath))
    writer.write(point.toString)
    writer.close()
    
    println(s"坐标点 $point 已保存到文件: $filePath")
  }
  
  def generateRandomFileName(): String = {
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val random = new Random()
    val sb = new StringBuilder()
    
    for (_ <- 1 to 10) {
      sb.append(chars.charAt(random.nextInt(chars.length)))
    }
    
    sb.toString()
  }
}