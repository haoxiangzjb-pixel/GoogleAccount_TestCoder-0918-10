package com.example.demo.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class RandomController_vrgptlbk {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST Controller!";
    }

    @GetMapping("/status")
    public String getStatus() {
        return "Server is running successfully";
    }
}
