package com.example.provider;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
public class HelloController {

    @Value("${message:Hello World}")
    private String message;

    @GetMapping("/hello")
    public Map<String, Object> hello() {
        return Map.of(
                "message", message,
                "port", System.getProperty("server.port", "unknown")
        );
    }
}
