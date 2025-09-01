package com.fitconnect;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = { "com.fitconnect", "com.fitconnect.mapper" })
public class FitConnectApplication {

	public static void main(String[] args) {
		SpringApplication.run(FitConnectApplication.class, args);
	}

}
