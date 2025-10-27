/*
 * Kotlin协程网络请求示例
 * 此文件演示如何使用Kotlin协程发起网络请求并保存到随机命名的.kt文件中
 */

import kotlinx.coroutines.*
import java.io.File
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter
import kotlin.random.Random

// 模拟网络请求函数（在实际应用中，这里会是真实的网络请求）
suspend fun simulateNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    delay(1000) // 模拟网络延迟
    """
    {
        "url": "$url",
        "status": "success",
        "timestamp": "${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}",
        "data": {
            "message": "Sample response from network request",
            "id": ${Random.nextInt(1000, 9999)},
            "headers": {
                "content-type": "application/json",
                "server": "example-server"
            }
        }
    }
    """.trimIndent()
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val timestamp = System.currentTimeMillis()
    val randomSuffix = Random.nextInt(100, 999)
    return "network_response_${timestamp}_${randomSuffix}.kt"
}

// 将响应保存到.kt文件的函数
fun saveResponseToKtFile(response: String, fileName: String) {
    val ktContent = """/*
 * Network Response File
 * Generated at: ${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}
 * Source: Network request simulation
 */

val networkResponse = \"\"\"
$response
\"\"\"

// You can process the response here
println("Network response saved to: $fileName")
println("Response length: ${response.length} characters")

// Additional processing can be done here
// For example: JSON parsing, data extraction, etc.
"""
    File(fileName).writeText(ktContent)
}

// 主函数
fun main() = runBlocking {
    println("Starting network request with Kotlin Coroutines...")
    
    // 创建多个网络请求任务
    val requests = listOf(
        async { simulateNetworkRequest("https://api.example.com/data") },
        async { simulateNetworkRequest("https://api.example.com/users") },
        async { simulateNetworkRequest("https://api.example.com/posts") }
    )
    
    // 等待所有请求完成
    val responses = awaitAll(*requests.toTypedArray())
    
    println("All network requests completed!")
    
    // 将每个响应保存到随机命名的.kt文件
    responses.forEachIndexed { index, response ->
        val fileName = generateRandomFileName()
        saveResponseToKtFile(response, fileName)
        println("Saved response $index to $fileName")
    }
    
    // 创建一个汇总文件
    val summaryFileName = generateRandomFileName()
    val summaryContent = """/*
 * Network Requests Summary
 * Generated at: ${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}
 * Total requests: ${responses.size}
 */

val requestsData = listOf(
    ${responses.map { 
        "\"\"\"${it.replace("\"", "\\\"").replace("\n", "\\n")}\"\"\"" 
    }.joinToString(",\n    ")}
)

println("Summary of ${responses.size} network requests saved to $summaryFileName")
"""
    
    File(summaryFileName).writeText(summaryContent)
    println("Summary saved to $summaryFileName")
    
    println("All tasks completed! Random .kt files have been created with network response data.")
}