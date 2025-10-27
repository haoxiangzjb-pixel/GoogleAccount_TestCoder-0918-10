import kotlin.random.Random
import java.io.File
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter

// 模拟网络请求的函数
fun simulateNetworkRequest(): String {
    println("Simulating network request...")
    Thread.sleep(2000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": "${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}",
                "id": ${Random.nextInt(1000, 9999)}
            }
        }
    """.trimIndent()
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val timestamp = System.currentTimeMillis()
    val randomSuffix = Random.nextInt(100, 999)
    return "network_response_${timestamp}_${randomSuffix}.$extension"
}

// 主函数
fun main() {
    println("Starting network request simulation...")
    
    // 模拟网络请求
    val response = simulateNetworkRequest()
    println("Network request completed!")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    
    // 创建.kt文件内容
    val fileContent = """/*
 * Network Response File
 * Generated at: ${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}
 */

val networkResponse = \"\"\"
$response
\"\"\"

// Process the response
println("Network response saved to this file")
println("Response length: ${response.length} characters")

// You can add more processing logic here
// For example, parsing JSON, extracting data, etc.
"""
    
    // 写入文件
    File(randomFileName).writeText(fileContent)
    println("Response saved to: $randomFileName")
    
    // 创建多个随机命名的.kt文件作为示例
    for (i in 1..3) {
        val fileName = generateRandomFileName("kt")
        val content = """/*
 * Additional Network Response File $i
 * Created at: ${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}
 * Request ID: ${Random.nextInt(10000, 99999)}
 */

val response_$i = \"\"\"
{
    "requestId": $i,
    "status": "completed",
    "data": "Sample data for request $i",
    "timestamp": "${LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))}"
}
\"\"\"

println("Response $i saved to $fileName")
"""
        File(fileName).writeText(content)
        println("Created additional file: $fileName")
    }
    
    println("All tasks completed! Random .kt files have been created with network response data.")
}