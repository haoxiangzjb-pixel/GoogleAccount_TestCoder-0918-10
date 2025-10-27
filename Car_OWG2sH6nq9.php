<?php

class Car {
    private $brand;
    private $model;
    private $year;
    private $isRunning;
    
    public function __construct($brand = "Unknown", $model = "Unknown", $year = 2020) {
        $this->brand = $brand;
        $this->model = $model;
        $this->year = $year;
        $this->isRunning = false;
    }
    
    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->year} {$this->brand} {$this->model} has started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }
    
    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->brand} {$this->model} has stopped.\n";
        } else {
            echo "The car is already stopped.\n";
        }
    }
    
    public function getStatus() {
        return $this->isRunning ? "running" : "stopped";
    }
    
    public function getDetails() {
        return "{$this->year} {$this->brand} {$this->model}";
    }
}

// Example usage:
$myCar = new Car("Toyota", "Camry", 2022);
echo "Car details: " . $myCar->getDetails() . "\n";
echo "Initial status: " . $myCar->getStatus() . "\n";
$myCar->start();
echo "Status after start: " . $myCar->getStatus() . "\n";
$myCar->stop();
echo "Status after stop: " . $myCar->getStatus() . "\n";