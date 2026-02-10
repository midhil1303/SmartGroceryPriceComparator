package com.grocery.comparator.dto;

import java.math.BigDecimal;

/**
 * Data Transfer Object for individual store price information
 * 
 * Contains price information for a product at a specific store.
 */
public class StorePriceInfo {
    
    private String storeName;
    private String productName;
    private String productCategory;
    private String productUnit;
    private BigDecimal price;
    private boolean isAvailable;
    
    // Default constructor
    public StorePriceInfo() {}
    
    // Constructor with parameters
    public StorePriceInfo(String storeName, String productName, String productCategory,
                         String productUnit, BigDecimal price, boolean isAvailable) {
        this.storeName = storeName;
        this.productName = productName;
        this.productCategory = productCategory;
        this.productUnit = productUnit;
        this.price = price;
        this.isAvailable = isAvailable;
    }
    
    // Getters and Setters
    public String getStoreName() {
        return storeName;
    }
    
    public void setStoreName(String storeName) {
        this.storeName = storeName;
    }
    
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
    
    public BigDecimal getPrice() {
        return price;
    }
    
    public void setPrice(BigDecimal price) {
        this.price = price;
    }
    
    public boolean isAvailable() {
        return isAvailable;
    }
    
    public void setAvailable(boolean available) {
        isAvailable = available;
    }
    
    @Override
    public String toString() {
        return "StorePriceInfo{" +
                "storeName='" + storeName + '\'' +
                ", productName='" + productName + '\'' +
                ", productCategory='" + productCategory + '\'' +
                ", productUnit='" + productUnit + '\'' +
                ", price=" + price +
                ", isAvailable=" + isAvailable +
                '}';
    }
}


