import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 示例网络请求函数，使用协程发起HTTP请求
suspend fun performNetworkRequest(): String {
    return withTimeout(5000) { // 设置5秒超时
        try {
            // 模拟网络请求（实际应用中这里会是真实的HTTP请求）
            delay(1000) // 模拟网络延迟
            "Network request completed successfully!"
        } catch (e: TimeoutCancellationException) {
            "Request timed out"
        } catch (e: Exception) {
            "Request failed: ${e.message}"
        }
    }
}

fun main() = runBlocking {
    println("Starting network request...")
    
    // 使用协程发起网络请求
    val result = async { performNetworkRequest() }
    
    // 等待结果
    val response = result.await()
    println(response)
    
    // 生成随机文件名
    val randomFileName = "RequestResult_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    
    // 将结果保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText("// Network Request Result\nval result = \"$response\"\n")
    
    println("Result saved to: $randomFileName")
}