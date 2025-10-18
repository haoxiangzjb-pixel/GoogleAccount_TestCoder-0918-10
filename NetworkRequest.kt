import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 示例网络请求函数，使用协程
suspend fun makeNetworkRequest(): String {
    return withTimeout(5000) { // 设置超时时间为5秒
        delay(1000) // 模拟网络延迟
        // 这里是模拟的网络请求结果
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomId": "${UUID.randomUUID()}"
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "Response_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("数据已保存到文件: $randomFileName")
}

fun main() = runBlocking {
    try {
        println("开始发起网络请求...")
        val response = makeNetworkRequest()
        
        // 创建包含响应数据的Kotlin代码
        val ktFileContent = """
            // 网络请求响应数据
            object NetworkResponse {
                val response = ${response.replace("\n", "\n    ")}
                
                fun printResponse() {
                    println("网络请求响应:")
                    println(response)
                }
            }
            
            fun main() {
                NetworkResponse.printResponse()
            }
        """.trimIndent()
        
        saveToRandomKtFile(ktFileContent)
        println("任务完成!")
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}