# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 文件说明

1. `NetworkRequestExample.kt` - 模拟网络请求的示例
2. `RealNetworkRequestExample.kt` - 使用Ktor客户端进行真实网络请求的示例
3. `build.gradle.kts` - Gradle构建文件，包含协程和网络请求依赖
4. `settings.gradle.kts` - Gradle设置文件

## 依赖项

项目使用以下依赖：
- `kotlinx-coroutines-core`: Kotlin协程核心库
- `ktor-client-core` 和 `ktor-client-cio`: Ktor HTTP客户端库

## 代码特点

- 使用`kotlinx.coroutines`库进行异步编程
- 使用`withContext(Dispatchers.IO)`在IO线程上执行网络请求
- 使用`withTimeout`设置请求超时
- 使用`UUID.randomUUID()`生成随机文件名
- 包含错误处理机制

## 运行方式

要运行此项目，需要：

1. 安装JDK 8或更高版本
2. 安装Gradle
3. 执行以下命令：
   ```bash
   cd /workspace
   ./gradlew run
   ```

或者使用Gradle Wrapper：
```bash
./gradlew build
./gradlew run
```

## 功能说明

1. 程序启动后，使用协程发起网络请求
2. 请求完成后，将结果保存到以"RandomFile_"开头的随机命名.kt文件中
3. 文件包含网络请求的结果和生成时间
4. 即使网络请求失败，错误信息也会保存到随机命名的.kt文件中