package com.grocery.comparator.entity;

import jakarta.persistence.*;

/**
 * Entity representing a Product in the grocery price comparison system
 * 
 * Each product has a unique ID, name, category, and description.
 * Products are linked to stores through the StorePrice entity.
 */
@Entity
@Table(name = "products")
public class Product {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "name", nullable = false)
    private String name;
    
    @Column(name = "category")
    private String category;
    
    @Column(name = "description")
    private String description;
    
    @Column(name = "unit")
    private String unit; // e.g., "kg", "piece", "liter"
    
    // Default constructor
    public Product() {}
    
    // Constructor with parameters
    public Product(String name, String category, String description, String unit) {
        this.name = name;
        this.category = category;
        this.description = description;
        this.unit = unit;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getUnit() {
        return unit;
    }
    
    public void setUnit(String unit) {
        this.unit = unit;
    }
    
    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", description='" + description + '\'' +
                ", unit='" + unit + '\'' +
                '}';
    }
}


