package com.grocery.comparator.controller;

import com.grocery.comparator.dto.PriceComparisonResponse;
import com.grocery.comparator.dto.StorePricesResponse;
import com.grocery.comparator.service.PriceComparisonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * REST Controller for price comparison operations
 * 
 * Provides endpoints for:
 * - Getting all store prices
 * - Comparing prices for specific products
 */
@RestController
@RequestMapping("/api")
@CrossOrigin(origins = {"http://localhost:3000", "http://127.0.0.1:3000"})
public class PriceComparisonController {
    
    @Autowired
    private PriceComparisonService priceComparisonService;
    
    /**
     * GET endpoint to fetch all product prices across all stores
     * 
     * @return ResponseEntity containing StorePricesResponse with all store prices
     */
    @GetMapping("/stores/prices")
    public ResponseEntity<StorePricesResponse> getAllStorePrices() {
        StorePricesResponse response = priceComparisonService.getAllStorePrices();
        
        if (response.isSuccess()) {
            return ResponseEntity.ok(response);
        } else {
            return ResponseEntity.badRequest().body(response);
        }
    }
    
    /**
     * POST endpoint to compare prices for a list of products
     * 
     * @param productNames list of product names to compare
     * @return ResponseEntity containing PriceComparisonResponse with comparison results
     */
    @PostMapping("/compare")
    public ResponseEntity<PriceComparisonResponse> comparePrices(@RequestBody List<String> productNames) {
        // Validate input
        if (productNames == null || productNames.isEmpty()) {
            PriceComparisonResponse errorResponse = new PriceComparisonResponse();
            errorResponse.setMessage("Product names list cannot be empty");
            errorResponse.setSuccess(false);
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        // Filter out empty strings and trim whitespace
        List<String> validProductNames = productNames.stream()
                .filter(name -> name != null && !name.trim().isEmpty())
                .map(String::trim)
                .collect(java.util.stream.Collectors.toList());
        
        if (validProductNames.isEmpty()) {
            PriceComparisonResponse errorResponse = new PriceComparisonResponse();
            errorResponse.setMessage("No valid product names provided");
            errorResponse.setSuccess(false);
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        PriceComparisonResponse response = priceComparisonService.comparePrices(validProductNames);
        
        if (response.isSuccess()) {
            return ResponseEntity.ok(response);
        } else {
            return ResponseEntity.badRequest().body(response);
        }
    }
    
    /**
     * GET endpoint for health check
     * 
     * @return ResponseEntity with simple status message
     */
    @GetMapping("/health")
    public ResponseEntity<String> healthCheck() {
        return ResponseEntity.ok("Smart Grocery Price Comparator API is running!");
    }
}


