package main

import (
	"fmt"
	"net/http"
)

func helloHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hello")
}

func main() {
	http.HandleFunc("/", helloHandler)
	fmt.Println("Server starting on :8081")
	http.ListenAndServe(":8081", nil)
}