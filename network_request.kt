import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

fun main() = runBlocking {
    // 发起网络请求
    val response = async(Dispatchers.IO) {
        fetchWebContent("https://httpbin.org/json")
    }
    
    // 获取响应内容
    val content = response.await()
    
    // 生成随机文件名
    val randomFileName = "random_${UUID.randomUUID()}.kt"
    
    // 将内容保存到随机命名的.kt文件中
    File(randomFileName).writeText(content)
    
    println("网络请求内容已保存到: $randomFileName")
}

suspend fun fetchWebContent(url: String): String = withContext(Dispatchers.IO) {
    try {
        URL(url).readText()
    } catch (e: Exception) {
        "Error fetching content: ${e.message}"
    }
}