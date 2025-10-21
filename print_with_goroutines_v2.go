package main

import (
	"fmt"
	"sync"
)

func printNumber(num int) {
	fmt.Printf("Goroutine printing: %d\n", num)
}

func main() {
	// 使用WaitGroup来等待所有协程完成
	var wg = &sync.WaitGroup{}
	
	// 启动10个协程来打印数字1到10
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			printNumber(n)
		}(i)
	}
	
	// 等待所有协程完成
	wg.Wait()
	
	fmt.Println("All goroutines completed")
}