package main

import (
	"net/http"
)

func main() {
	http.HandleFunc("/index", func(responseWriter http.ResponseWriter, request *http.Request) {
		//fmt.Println(responseWriter, "index")
		responseWriter.Write([]byte("index"))
	})
	http.ListenAndServe(":8080", nil)
}
