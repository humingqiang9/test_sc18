/**
 * Classe selada que representa diferentes estados em um sistema
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class Dados(val mensagem: String) : Estado()
}

// Exemplo de uso da classe selada
fun main() {
    val estado: Estado = Estado.Sucesso
    
    when (estado) {
        is Estado.Carregando -> println("Carregando...")
        is Estado.Sucesso -> println("Operação bem-sucedida!")
        is Estado.Erro -> println("Ocorreu um erro!")
        is Estado.Dados -> println("Dados recebidos: ${estado.mensagem}")
    }
}