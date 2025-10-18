import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

/**
 * 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件中的完整示例
 */
fun main() = runBlocking {
    println("开始使用Kotlin协程发起网络请求...")
    
    // 使用协程发起网络请求
    val response = async(Dispatchers.IO) {
        fetchWebContent("https://httpbin.org/json")
    }
    
    // 等待网络请求完成并获取响应内容
    val content = response.await()
    
    // 生成随机文件名
    val randomFileName = "random_${UUID.randomUUID()}.kt"
    
    // 将内容保存到随机命名的.kt文件中
    withContext(Dispatchers.IO) {
        File(randomFileName).writeText(content)
    }
    
    println("网络请求内容已保存到: $randomFileName")
    
    // 可选：异步执行其他任务
    launch {
        println("其他任务正在后台执行...")
    }
}

/**
 * 使用协程安全的IO调度器获取网络内容
 */
suspend fun fetchWebContent(url: String): String = withContext(Dispatchers.IO) {
    try {
        println("正在请求: $url")
        URL(url).readText()
    } catch (e: Exception) {
        "Error fetching content: ${e.message}"
    }
}

/**
 * 协程的其他使用示例
 */
suspend fun coroutineExample() {
    // 并发执行多个任务
    val task1 = async { delay(1000); "Task 1 completed" }
    val task2 = async { delay(1500); "Task 2 completed" }
    
    // 等待所有任务完成
    val result1 = task1.await()
    val result2 = task2.await()
    
    println("$result1, $result2")
    
    // 使用withContext切换上下文
    val result = withContext(Dispatchers.Default) {
        // 在Default调度器上执行CPU密集型任务
        (1..1000000).sum()
    }
    
    println("计算结果: $result")
}