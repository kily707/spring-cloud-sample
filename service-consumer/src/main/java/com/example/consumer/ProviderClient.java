package com.example.consumer;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Map;

@FeignClient(name = "service-provider")
public interface ProviderClient {
    @GetMapping("/hello")
    Map<String, Object> hello();
}
