# Kotlin协程网络请求示例

本项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 代码实现

实际的Kotlin代码如下：

```kotlin
import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.util.*

suspend fun main() {
    val client = HttpClient.newHttpClient()
    
    try {
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI.create("https://httpbin.org/json")) // 一个提供JSON测试响应的API
            .build()
        
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        }
        
        val responseBody = response.body()
        
        println("网络请求成功，响应内容：")
        println(responseBody)
        
        // 生成随机文件名
        val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容写入随机命名的.kt文件
        file.writeText("// 网络请求响应内容\nval responseContent = \"\"\"$responseBody\"\"\"")
        
        println("响应内容已保存到文件: $randomFileName")
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}
```

## 实现要点

1. 使用`kotlinx.coroutines`库中的协程功能
2. 使用Java 11+内置的`java.net.http`包发起HTTP请求
3. 使用`withContext(Dispatchers.IO)`在IO调度器上执行网络操作
4. 使用`UUID.randomUUID()`生成随机文件名
5. 将网络响应内容写入随机命名的.kt文件

## 依赖配置

在`build.gradle.kts`中需要添加以下依赖：

```kotlin
dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
}
```

## 随机命名的.kt文件示例

下面是一个随机命名的.kt文件示例：
```kotlin
// 网络请求响应内容
val responseContent = """{
  "slideshow": {
    "author": "Yours Truly",
    "date": "date of publication",
    "slides": [
      {
        "title": "Wake up to WonderWidgets!",
        "type": "all"
      },
      {
        "items": [
          "Why <em>WonderWidgets</em> are great",
          "Who <em>buys</em> WonderWidgets"
        ],
        "title": "Overview",
        "type": "all"
      }
    ],
    "title": "Sample Slide Show"
  }
}"""
```
