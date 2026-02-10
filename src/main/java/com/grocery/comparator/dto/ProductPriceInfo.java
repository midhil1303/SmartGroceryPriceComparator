package com.grocery.comparator.dto;

import java.math.BigDecimal;
import java.util.Map;

/**
 * Data Transfer Object for individual product price information
 * 
 * Contains price information for a single product across all stores,
 * including the cheapest store identification.
 */
public class ProductPriceInfo {
    
    private String productName;
    private String productCategory;
    private String productUnit;
    private Map<String, BigDecimal> storePrices; // Store name -> Price
    private String cheapestStoreName;
    private BigDecimal cheapestPrice;
    private boolean found;
    
    // Default constructor
    public ProductPriceInfo() {}
    
    // Constructor with parameters
    public ProductPriceInfo(String productName, String productCategory, String productUnit,
                           Map<String, BigDecimal> storePrices, String cheapestStoreName,
                           BigDecimal cheapestPrice, boolean found) {
        this.productName = productName;
        this.productCategory = productCategory;
        this.productUnit = productUnit;
        this.storePrices = storePrices;
        this.cheapestStoreName = cheapestStoreName;
        this.cheapestPrice = cheapestPrice;
        this.found = found;
    }
    
    // Getters and Setters
    public String getProductName() {
        return productName;
    }
    
    public void setProductName(String productName) {
        this.productName = productName;
    }
    
    public String getProductCategory() {
        return productCategory;
    }
    
    public void setProductCategory(String productCategory) {
        this.productCategory = productCategory;
    }
    
    public String getProductUnit() {
        return productUnit;
    }
    
    public void setProductUnit(String productUnit) {
        this.productUnit = productUnit;
    }
    
    public Map<String, BigDecimal> getStorePrices() {
        return storePrices;
    }
    
    public void setStorePrices(Map<String, BigDecimal> storePrices) {
        this.storePrices = storePrices;
    }
    
    public String getCheapestStoreName() {
        return cheapestStoreName;
    }
    
    public void setCheapestStoreName(String cheapestStoreName) {
        this.cheapestStoreName = cheapestStoreName;
    }
    
    public BigDecimal getCheapestPrice() {
        return cheapestPrice;
    }
    
    public void setCheapestPrice(BigDecimal cheapestPrice) {
        this.cheapestPrice = cheapestPrice;
    }
    
    public boolean isFound() {
        return found;
    }
    
    public void setFound(boolean found) {
        this.found = found;
    }
    
    @Override
    public String toString() {
        return "ProductPriceInfo{" +
                "productName='" + productName + '\'' +
                ", productCategory='" + productCategory + '\'' +
                ", productUnit='" + productUnit + '\'' +
                ", storePrices=" + storePrices +
                ", cheapestStoreName='" + cheapestStoreName + '\'' +
                ", cheapestPrice=" + cheapestPrice +
                ", found=" + found +
                '}';
    }
}


