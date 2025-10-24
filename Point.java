import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

// 使用Java记录(Record)来模拟Scala样例类的功能
public record Point(double x, double y) {
    @Override
    public String toString() {
        return String.format("Point(%.1f, %.1f)", x, y);
    }
}

class PointApp {
    public static void main(String[] args) {
        // 创建一个坐标点实例
        Point point = new Point(3.5, 7.2);
        System.out.println("创建的坐标点: " + point);

        // 生成随机文件名
        Random random = new Random();
        String randomFileName = "point_" + random.nextInt(10000) + ".txt";
        System.out.println("保存到文件: " + randomFileName);

        // 将坐标点信息写入随机命名的文件
        try (FileWriter writer = new FileWriter(randomFileName)) {
            writer.write(point.toString());
            System.out.println("坐标点已保存到文件: " + randomFileName);
        } catch (IOException e) {
            System.err.println("写入文件时出错: " + e.getMessage());
        }
    }
}