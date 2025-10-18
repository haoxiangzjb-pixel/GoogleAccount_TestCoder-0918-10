@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchNetworkData(): String {
    // 使用delay模拟网络请求延迟
    delay(1000)
    return "Sample network response data"
}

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
        val result = withTimeout(5000) { // 5秒超时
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
        
        println("网络请求成功，结果已保存到: $randomFileName")
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${'$'}{e.message}")
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
    }
}

main()