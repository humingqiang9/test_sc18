package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, count int) {
	for i := 1; i <= count; i++ {
		message := fmt.Sprintf("Message %d from producer", i)
		ch <- message
		fmt.Printf("Sent: %s\n", message)
		time.Sleep(time.Millisecond * 500) // Simulate some work
	}
	close(ch) // Close the channel when done
}

func consumer(ch <-chan string, filename string) {
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Error creating file: %v\n", err)
		return
	}
	defer file.Close()

	for message := range ch { // Read from channel until it's closed
		fmt.Printf("Received: %s\n", message)
		_, err := file.WriteString(message + "\n")
		if err != nil {
			fmt.Printf("Error writing to file: %v\n", err)
			return
		}
	}
	fmt.Printf("Data saved to file: %s\n", filename)
}

func generateRandomFilename() string {
	rand.Seed(time.Now().UnixNano())
	chars := "abcdefghijklmnopqrstuvwxyz0123456789"
	filename := "output_"
	for i := 0; i < 10; i++ {
		filename += string(chars[rand.Intn(len(chars))])
	}
	filename += ".txt"
	return filename
}

func main() {
	// Create a channel for communication
	ch := make(chan string, 2) // Buffered channel with capacity 2

	// Generate a random filename
	filename := generateRandomFilename()

	// Start the consumer goroutine
	go consumer(ch, filename)

	// Start the producer goroutine
	go producer(ch, 5)

	// Wait a bit for goroutines to finish
	time.Sleep(time.Second * 4)
	fmt.Println("Program completed")
}