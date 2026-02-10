package com.grocery.comparator.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * Entity representing the price of a product at a specific store
 * 
 * This entity links products and stores with their respective prices.
 * It includes price history tracking with timestamps.
 */
@Entity
@Table(name = "store_prices", 
       uniqueConstraints = @UniqueConstraint(columnNames = {"store_id", "product_id"}))
public class StorePrice {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "store_id", nullable = false)
    private Store store;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;
    
    @Column(name = "price", nullable = false, precision = 10, scale = 2)
    private BigDecimal price;
    
    @Column(name = "last_updated")
    private LocalDateTime lastUpdated;
    
    @Column(name = "is_available")
    private Boolean isAvailable = true;
    
    // Default constructor
    public StorePrice() {}
    
    // Constructor with parameters
    public StorePrice(Store store, Product product, BigDecimal price) {
        this.store = store;
        this.product = product;
        this.price = price;
        this.lastUpdated = LocalDateTime.now();
        this.isAvailable = true;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public Store getStore() {
        return store;
    }
    
    public void setStore(Store store) {
        this.store = store;
    }
    
    public Product getProduct() {
        return product;
    }
    
    public void setProduct(Product product) {
        this.product = product;
    }
    
    public BigDecimal getPrice() {
        return price;
    }
    
    public void setPrice(BigDecimal price) {
        this.price = price;
        this.lastUpdated = LocalDateTime.now();
    }
    
    public LocalDateTime getLastUpdated() {
        return lastUpdated;
    }
    
    public void setLastUpdated(LocalDateTime lastUpdated) {
        this.lastUpdated = lastUpdated;
    }
    
    public Boolean getIsAvailable() {
        return isAvailable;
    }
    
    public void setIsAvailable(Boolean isAvailable) {
        this.isAvailable = isAvailable;
    }
    
    @Override
    public String toString() {
        return "StorePrice{" +
                "id=" + id +
                ", store=" + store.getName() +
                ", product=" + product.getName() +
                ", price=" + price +
                ", lastUpdated=" + lastUpdated +
                ", isAvailable=" + isAvailable +
                '}';
    }
}


