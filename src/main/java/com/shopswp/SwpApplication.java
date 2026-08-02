package com.shopswp;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
//@SpringBootApplication(exclude = org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration.class)
public class SwpApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(SwpApplication.class, args);
    }

}
