import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 创建HTTP客户端
val client = HttpClient(CIO) {
    install(HttpTimeout) {
        requestTimeoutMillis = 5000
        connectTimeoutMillis = 5000
        socketTimeoutMillis = 5000
    }
}

// 使用协程发起真实的网络请求
suspend fun fetchRealNetworkData(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers {
                append("User-Agent", "Kotlin Coroutine Client")
            }
        }
        val responseBody = response.bodyAsText()
        "HTTP状态码: ${response.status.value}\n响应内容: $responseBody"
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("内容已保存到: $randomFileName")
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val result = withTimeout(10000) { // 设置10秒超时
            fetchRealNetworkData()
        }
        
        println("收到响应")
        
        // 准备要保存到文件的内容
        val fileContent = """
            // 随机生成的Kotlin文件
            // 生成时间: ${Date()}
            
            fun main() {
                println("网络请求结果:")
                println(\"\"\"$result\"\"\")
            }
            
            // 网络请求结果
            val networkResult = \"\"\"$result\"\"\"
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToRandomKtFile(fileContent)
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        
        // 即使请求失败，也保存错误信息到随机命名的.kt文件
        val errorContent = """
            // 随机生成的Kotlin文件 (错误情况)
            // 生成时间: ${Date()}
            
            fun main() {
                println("网络请求失败:")
                println("${e.message}")
            }
            
            // 错误信息
            val errorMessage = "${e.message}"
        """.trimIndent()
        
        saveToRandomKtFile(errorContent)
    } finally {
        client.close() // 关闭HTTP客户端
    }
}