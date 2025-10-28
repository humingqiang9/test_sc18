#!/usr/bin/env kotlin

@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")

import kotlinx.coroutines.*
import java.io.File
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的示例
 * 这是一个Kotlin脚本文件，可以直接运行
 */
suspend fun main() {
    println("开始使用Kotlin协程发起网络请求...")
    
    try {
        // 模拟网络请求 - 在实际应用中，这里会是真实的网络调用
        val responseBody = simulateNetworkRequest()
        
        println("网络请求成功，响应内容：")
        println(responseBody)
        
        // 生成随机文件名
        val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容写入随机命名的.kt文件
        file.writeText("// 网络请求响应内容\nval responseContent = \"\"\"$responseBody\"\"\"")
        
        println("响应内容已保存到文件: $randomFileName")
        println("文件内容预览:")
        println(file.readText())
        
        // 列出当前目录的.kt文件
        println("\n当前目录中的.kt文件:")
        File(".").listFiles { _, name -> name.endsWith(".kt") }?.forEach { 
            println("- ${it.name} (${it.length()} bytes)") 
        }
        
    } catch (e: Exception) {
        println("请求处理失败: ${e.message}")
    }
}

/**
 * 模拟网络请求的函数
 * 在实际应用中，这里会使用HttpClient发起真正的网络请求
 */
suspend fun simulateNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        
        // 返回模拟的响应内容
        """{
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
    }
}

// 启动主协程
runBlocking {
    main()
}