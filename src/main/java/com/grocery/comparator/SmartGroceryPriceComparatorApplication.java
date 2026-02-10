package com.grocery.comparator;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Main Spring Boot Application class for Smart Grocery Price Comparator
 * 
 * This application provides a web service to compare grocery prices across multiple stores.
 * Features include:
 * - Price comparison across different stores
 * - Finding cheapest store for each product
 * - RESTful API endpoints for frontend integration
 */
@SpringBootApplication
public class SmartGroceryPriceComparatorApplication {

    public static void main(String[] args) {
        SpringApplication.run(SmartGroceryPriceComparatorApplication.class, args);
    }
}


