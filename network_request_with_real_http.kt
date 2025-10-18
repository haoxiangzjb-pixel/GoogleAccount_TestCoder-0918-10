import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 真实的网络请求函数
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    try {
        // 创建HttpClient实例
        val client = HttpClient.newHttpClient()
        
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(10))
            .header("Accept", "application/json")
            .GET()
            .build()
        
        // 异步执行请求
        val response = client.sendAsync(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            .await() // 挂起等待响应
        
        "网络请求成功，状态码: ${response.statusCode()}, 响应: ${response.body().take(200)}..."
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = StringBuilder("network_response_")
    for (i in 0 until 8) {
        fileName.append(('a'..'z').random())
    }
    fileName.append(".kt")
    return fileName.toString()
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        // 发起网络请求
        val result = withTimeout(15000) { // 15秒超时
            fetchNetworkData()
        }
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 将结果保存到随机命名的.kt文件中
        File(filePath).writeText("""
            // 网络请求结果
            val networkResponse = "$result"
            
            fun main() {
                println("网络请求结果: ${'$'}networkResponse")
            }
        """.trimIndent())
        
        println("网络请求完成，结果已保存到: $randomFileName")
        
    } catch (e: kotlinx.coroutines.TimeoutCancellationException) {
        println("网络请求超时: ${'$'}{e.message}")
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
    }
}