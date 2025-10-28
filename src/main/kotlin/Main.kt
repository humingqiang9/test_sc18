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