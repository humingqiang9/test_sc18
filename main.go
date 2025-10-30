package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, id int) {
	// Simula a produção de dados
	for i := 0; i < 5; i++ {
		data := fmt.Sprintf("Goroutine %d - Item %d", id, i)
		ch <- data
		time.Sleep(time.Millisecond * time.Duration(rand.Intn(500))) // Simula tempo variável de processamento
	}
	
	// Fecha o canal quando terminar
	if id == 2 { // Apenas uma goroutine fecha o canal
		close(ch)
	}
}

func main() {
	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("output_%d.txt", rand.Intn(10000))
	
	// Cria canal para comunicação entre goroutines
	ch := make(chan string)
	
	// Inicia múltiplas goroutines produtoras
	go producer(ch, 1)
	go producer(ch, 2)
	
	// Coleta os dados do canal e escreve no arquivo
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()
	
	// Lê do canal até que ele seja fechado
	for data := range ch {
		fmt.Printf("Recebido: %s\n", data)
		_, err := file.WriteString(data + "\n")
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}
	
	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}