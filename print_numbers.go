package main

import (
	"fmt"
	"time"
)

func printNumbers(ch chan int) {
	for i := 1; i <= 10; i++ {
		ch <- i
	}
	close(ch)
}

func main() {
	ch := make(chan int)
	
	go printNumbers(ch)
	
	for num := range ch {
		fmt.Println(num)
		time.Sleep(time.Millisecond * 100) // 添加短暂延迟以观察协程效果
	}
}