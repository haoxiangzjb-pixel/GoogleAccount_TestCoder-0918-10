import java.io.File
import java.net.URL
import java.util.*

fun main() {
    // 发起网络请求
    val content = fetchWebContent("https://httpbin.org/json")
    
    // 生成随机文件名
    val randomFileName = "random_${UUID.randomUUID()}.kt"
    
    // 将内容保存到随机命名的.kt文件中
    File(randomFileName).writeText(content)
    
    println("网络请求内容已保存到: $randomFileName")
}

fun fetchWebContent(url: String): String {
    return try {
        URL(url).readText()
    } catch (e: Exception) {
        "Error fetching content: ${e.message}"
    }
}