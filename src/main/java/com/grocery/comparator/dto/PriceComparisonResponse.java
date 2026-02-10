package com.grocery.comparator.dto;

import java.math.BigDecimal;
import java.util.List;

/**
 * Data Transfer Object for price comparison response
 * 
 * Contains the comparison results including store-wise prices,
 * cheapest store information, and total cost calculations.
 */
public class PriceComparisonResponse {
    
    private List<ProductPriceInfo> productPrices;
    private BigDecimal totalCostFromCheapestStores;
    private String message;
    private boolean success;
    
    // Default constructor
    public PriceComparisonResponse() {}
    
    // Constructor with parameters
    public PriceComparisonResponse(List<ProductPriceInfo> productPrices, 
                                 BigDecimal totalCostFromCheapestStores, 
                                 String message, 
                                 boolean success) {
        this.productPrices = productPrices;
        this.totalCostFromCheapestStores = totalCostFromCheapestStores;
        this.message = message;
        this.success = success;
    }
    
    // Getters and Setters
    public List<ProductPriceInfo> getProductPrices() {
        return productPrices;
    }
    
    public void setProductPrices(List<ProductPriceInfo> productPrices) {
        this.productPrices = productPrices;
    }
    
    public BigDecimal getTotalCostFromCheapestStores() {
        return totalCostFromCheapestStores;
    }
    
    public void setTotalCostFromCheapestStores(BigDecimal totalCostFromCheapestStores) {
        this.totalCostFromCheapestStores = totalCostFromCheapestStores;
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
        return "PriceComparisonResponse{" +
                "productPrices=" + productPrices +
                ", totalCostFromCheapestStores=" + totalCostFromCheapestStores +
                ", message='" + message + '\'' +
                ", success=" + success +
                '}';
    }
}


