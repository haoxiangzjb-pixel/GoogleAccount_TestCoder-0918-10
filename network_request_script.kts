#!/usr/bin/env kotlin

// 添加协程依赖
@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")

import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.io.File
import kotlin.random.Random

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

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val timestamp = System.currentTimeMillis()
    val randomSuffix = Random.nextInt(100, 999)
    return "network_response_${timestamp}_${randomSuffix}.$extension"
}

// 主函数逻辑
println("Starting network request with Kotlin Coroutines...")

runBlocking {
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
    
    // 生成随机文件名并保存响应
    val randomFileName = generateRandomFileName("kt")
    
    // 创建.kt文件内容
    val fileContent = """/*
 * Network Response File
 * Generated at: ${java.time.LocalDateTime.now()}
 * Original Response Length: ${result.length} characters
 */

val networkResponse = \"\"\"
$result
\"\"\"

// Process the response
println("Network response saved to this file")
println("Response contains: ${if(result.contains("headers")) "headers" else "no headers"}")

// You can add more processing logic here
// For example, parsing JSON, extracting data, etc.
"""
    
    // 写入文件
    File(randomFileName).writeText(fileContent)
    println("Response saved to: $randomFileName")
    
    // 创建多个随机命名的.kt文件作为示例
    for (i in 1..2) {
        val fileName = generateRandomFileName("kt")
        val content = """/*
 * Additional Network Response File $i
 * Created at: ${java.time.LocalDateTime.now()}
 * Request Index: $i
 */

val response_$i = \"\"\"
{
    "requestId": $i,
    "status": "completed",
    "data": "Sample data for request $i",
    "timestamp": "${java.time.LocalDateTime.now()}"
}
\"\"\"

println("Response $i saved to $fileName")
"""
        File(fileName).writeText(content)
        println("Created additional file: $fileName")
    }
}

println("All tasks completed! Random .kt files have been created with network response data.")