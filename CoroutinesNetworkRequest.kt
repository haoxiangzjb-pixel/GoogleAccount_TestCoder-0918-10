import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// HTTP客户端实例
val client = OkHttpClient()

// 使用协程发起网络请求
suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    val request = Request.Builder()
        .url(url)
        .build()
    
    client.newCall(request).execute().use { response ->
        if (!response.isSuccessful) throw Exception("请求失败: ${response.code}")
        response.body?.string() ?: throw Exception("响应体为空")
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomFile(data: String): String {
    val randomFileName = "NetworkResult_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(randomFileName)
    
    file.writeText(
        """// 网络请求结果 - 生成于 ${Date()}
            |
            |object NetworkResult {
            |    const val RESPONSE = """${'"'}${'"'}${'"'}
            |${data.replace("\"\"\"", "\\\"\\\"\\\"")}
            |    """${'"'}${'"'}${'"'}
            |}
            |
            |fun main() {
            |    println("网络请求结果:")
            |    println(NetworkResult.RESPONSE)
            |}
        """.trimMargin()
    )
    
    return file.absolutePath
}

// 主函数
fun main() = runBlocking {
    println("使用Kotlin协程发起网络请求...")
    
    try {
        // 发起网络请求
        val result = withTimeout(15000) {
            makeNetworkRequest("https://httpbin.org/json")
        }
        
        // 保存到随机命名的.kt文件
        val filePath = saveDataToRandomFile(result)
        
        println("网络请求成功完成！")
        println("结果已保存到: $filePath")
        
        // 显示文件内容
        println("\n生成的文件内容:")
        println(File(filePath).readText())
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}