<?php

class Car
{
    private string $model;
    private bool $isRunning = false;

    public function __construct(string $model)
    {
        $this->model = $model;
    }

    public function start(): void
    {
        if ($this->isRunning) {
            echo "The {$this->model} is already running.\n";
            return;
        }

        $this->isRunning = true;
        echo "The {$this->model} has started.\n";
    }

    public function isRunning(): bool
    {
        return $this->isRunning;
    }
}

// 示例用法
// $car = new Car("Tesla Model 3");
// $car->start();
