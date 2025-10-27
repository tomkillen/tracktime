package main

import (
	"fmt"

	"github.com/tomkillen/tracktime/internal/version"
)

func main() {
	fmt.Println(version.GetVersionString())
}
