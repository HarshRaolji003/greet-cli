package main

import (
	"flag"
	"fmt"
)

func main() {
	name := flag.String("name", "World", "a name to say hello to")
	var times int
	flag.IntVar(&times, "times", 1, "how many times to greet")
	flag.Parse()

	fmt.Printf("Hello, %s!\n", *name)

	fmt.Println(times)
}
