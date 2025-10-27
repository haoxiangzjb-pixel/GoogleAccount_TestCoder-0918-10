import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟返回的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomNumber": "${Random().nextInt(1000)}"
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToFile(data: String): String {
    val randomFileName = "Output_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(randomFileName)
    
    file.writeText("""
        // Generated at ${Date()}
        object NetworkResponse {
            const val RESPONSE_DATA = ${data.replace("\n", "\\n")}
        }
    """.trimIndent())
    
    return file.absolutePath
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        val result = fetchData()
        val filePath = saveDataToFile(result)
        
        println("网络请求完成！")
        println("结果已保存到文件: $filePath")
        
        // 读取并显示保存的文件内容
        val savedFile = File(filePath)
        println("\n保存的文件内容:")
        println(savedFile.readText())
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}