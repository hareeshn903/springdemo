package com.kawser.cleanspringbootproject;

import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;

@Slf4j
@EnableCaching
@SpringBootApplication
@OpenAPIDefinition(
    security = @SecurityRequirement(name = "bearerAuth")
)
public class CleanSpringBootProjectApplication {

	public static void main(String[] args) {
		SpringApplication.run(CleanSpringBootProjectApplication.class, args);
		log.info("Application started successfully!");
	}

}
