/**
 * Generated at 2025-10-27 15:42:12.670817
 * Network response saved from coroutine-based request
 */
object NetworkResponse {
    const val DATA = """{
  "status": "success",
  "data": {
    "message": "Hello from simulated network request!",
    "timestamp": 1761579732670,
    "randomValue": 6283
  },
  "headers": {
    "Content-Type": "application/json",
    "Server": "MockServer/1.0"
  }
}"""
}

fun main() {
    println("网络响应数据:")
    println(NetworkResponse.DATA)
}
