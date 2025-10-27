#!/usr/bin/env kotlin

// 添加依赖（使用Gradle风格的注解）
@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数（因为直接的网络请求在kotlin脚本中比较复杂，这里模拟）
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟从网络获取的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": "${Random().nextInt(10000)}"
            },
            "headers": {
                "Content-Type": "application/json",
                "Server": "MockServer/1.0"
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomKtFile(data: String): String {
    val randomFileName = "NetworkResponse_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(randomFileName)
    
    file.writeText("""
        /**
         * Generated at ${Date()}
         * Network response saved from coroutine-based request
         */
        object NetworkResponse {
            const val DATA = """
        ${data.replace("\"\"\"", "\\\"\\\"\\\"")}
        """
        }
        
        fun main() {
            println("网络响应数据:")
            println(NetworkResponse.DATA)
        }
    """.trimIndent())
    
    println("数据已保存到: ${file.absolutePath}")
    return file.absolutePath
}

// 主执行逻辑
println("开始执行协程网络请求模拟...")

runBlocking {
    try {
        println("发起网络请求...")
        val networkData = fetchDataFromNetwork()
        
        println("请求完成，正在保存数据...")
        val filePath = saveDataToRandomKtFile(networkData)
        
        println("成功保存网络响应到随机命名的.kt文件: $filePath")
        
        // 显示生成的文件内容
        println("\n生成的文件内容:")
        println("-".repeat(50))
        println(File(filePath).readText())
        println("-".repeat(50))
        
    } catch (e: Exception) {
        println("执行过程中发生错误: ${e.message}")
        e.printStackTrace()
    }
}

println("脚本执行完成!")