import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*
import kotlin.random.Random

// 网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        val client = OkHttpClient()
        val request = Request.Builder()
            .url("https://httpbin.org/get")  // 使用一个测试API
            .build()
        
        try {
            client.newCall(request).execute().use { response ->
                response.body?.string() ?: "No response body"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        } finally {
            client.dispatcher.executorService.shutdown()
        }
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val randomString = (1..10).map { ('a'..'z').random() }.joinToString("")
    return "${'$'}{randomString}.kt"
}

// 将数据保存到随机命名的.kt文件的函数
fun saveToRandomKtFile(content: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    file.writeText(content)
    println("Data saved to: $fileName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        // 发起网络请求
        val result = performNetworkRequest()
        
        // 创建包含请求结果的Kotlin代码
        val ktFileContent = """
            // 网络请求结果 - 生成于 ${'$'}{Date()}
            object NetworkResult {
                val data = ${'$'}{result.replace("\n", "\n    ")}
            }
            
            fun main() {
                println("网络请求结果: ${'$'}{NetworkResult.data}")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToRandomKtFile(ktFileContent)
        
        println("网络请求完成，结果已保存到随机命名的.kt文件中")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}