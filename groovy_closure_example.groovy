#!/usr/bin/env groovy

// Exemplo de closure em Groovy para manipular coleções
def processarColecao = { colecao ->
    return colecao.findAll { it > 0 }  // Filtrar elementos positivos
                 .collect { it * 2 }    // Multiplicar cada elemento por 2
                 .sort()               // Ordenar a coleção
}

// Exemplo de uso do closure
def numeros = [-2, -1, 0, 1, 2, 3, 4, 5]
def resultado = processarColecao(numeros)

println "Coleção original: ${numeros}"
println "Resultado após processamento: ${resultado}"

// Outro exemplo com strings
def manipularStrings = { strings ->
    return strings.findAll { it.length() > 3 }  // Filtrar strings com mais de 3 caracteres
                 .collect { it.toUpperCase() }   // Converter para maiúsculas
                 .sort()                        // Ordenar
}

def palavras = ["ola", "mundo", "groovy", "closure", "exemplo", "ai"]
def resultadoStrings = manipularStrings(palavras)

println "\nColeção original de strings: ${palavras}"
println "Resultado após processamento: ${resultadoStrings}"

// Exemplo de closure com iteração e transformação
def somarPares = { lista ->
    return lista.findAll { it % 2 == 0 }  // Pegar apenas números pares
                 .sum()                   // Somar todos os pares
}

def numeros2 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def somaDosPares = somarPares(numeros2)

println "\nNúmeros: ${numeros2}"
println "Soma dos números pares: ${somaDosPares}"