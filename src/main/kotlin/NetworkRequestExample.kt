import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

// 网络请求函数，使用协程
suspend fun makeNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    try {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000 // 5秒超时
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        println("Response Code: $responseCode")
        
        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        
        reader.use { it ->
            var line: String?
            while (it.readLine().also { line = it } != null) {
                response.append(line).append("\n")
            }
        }
        
        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

// 主函数
fun main() = runBlocking {
    println("Starting network request with Kotlin Coroutines...")
    
    // 示例：获取HTTPBIN API的响应
    val job = async {
        makeNetworkRequest("https://httpbin.org/get")
    }
    
    // 可以在等待网络请求的同时执行其他操作
    delay(1000) // 模拟其他操作
    println("Doing other work while waiting for network request...")
    
    // 获取网络请求结果
    val result = job.await()
    println("Network request completed!")
    println("Response length: ${result.length} characters")
    
    // 保存响应到文件
    val randomFileName = "response_${System.currentTimeMillis()}.txt"
    writeFile(randomFileName, result)
    println("Response saved to $randomFileName")
    
    // 如果需要处理多个并发请求
    println("\nMaking multiple concurrent requests...")
    val requests = listOf(
        async { makeNetworkRequest("https://httpbin.org/delay/1") },
        async { makeNetworkRequest("https://httpbin.org/delay/2") },
        async { makeNetworkRequest("https://httpbin.org/json") }
    )
    
    val results = awaitAll(*requests.toTypedArray())
    println("All concurrent requests completed!")
    
    // 保存所有结果到随机命名的.kt文件
    for ((index, response) in results.withIndex()) {
        val fileName = "network_response_${System.currentTimeMillis()}_$index.kt"
        kotlin.io.writeFile(fileName, 
            """/*
 * Network Response File
 * Request Index: $index
 * Timestamp: ${System.currentTimeMillis()}
 */
            
val networkResponse = \"\"\"
$response
\"\"\"

println("Network response $index saved to file: $fileName")
        """.trimIndent())
        println("Saved response $index to $fileName")
    }
    
    println("All tasks completed!")
}

// 简化的文件写入函数
fun writeFile(fileName: String, content: String) {
    val file = java.io.File(fileName)
    file.writeText(content)
}