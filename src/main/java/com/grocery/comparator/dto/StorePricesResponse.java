package com.grocery.comparator.dto;

import java.util.List;

/**
 * Data Transfer Object for store prices response
 * 
 * Contains all product prices across all stores for the GET /api/stores/prices endpoint.
 */
public class StorePricesResponse {
    
    private List<StorePriceInfo> storePrices;
    private String message;
    private boolean success;
    
    // Default constructor
    public StorePricesResponse() {}
    
    // Constructor with parameters
    public StorePricesResponse(List<StorePriceInfo> storePrices, String message, boolean success) {
        this.storePrices = storePrices;
        this.message = message;
        this.success = success;
    }
    
    // Getters and Setters
    public List<StorePriceInfo> getStorePrices() {
        return storePrices;
    }
    
    public void setStorePrices(List<StorePriceInfo> storePrices) {
        this.storePrices = storePrices;
    }
    
    public String getMessage() {
        return message;
    }
    
    public void setMessage(String message) {
        this.message = message;
    }
    
    public boolean isSuccess() {
        return success;
    }
    
    public void setSuccess(boolean success) {
        this.success = success;
    }
    
    @Override
    public String toString() {
        return "StorePricesResponse{" +
                "storePrices=" + storePrices +
                ", message='" + message + '\'' +
                ", success=" + success +
                '}';
    }
}


