package com.grocery.comparator.repository;

import com.grocery.comparator.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository interface for Product entity
 * 
 * Provides CRUD operations and custom query methods for Product management.
 */
@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    
    /**
     * Find products by name (case-insensitive)
     * @param name the product name
     * @return List of products matching the name
     */
    List<Product> findByNameContainingIgnoreCase(String name);
    
    /**
     * Find a product by exact name (case-insensitive)
     * @param name the product name
     * @return Product entity if found, null otherwise
     */
    Product findByNameIgnoreCase(String name);
    
    /**
     * Find products by category
     * @param category the product category
     * @return List of products in the category
     */
    List<Product> findByCategory(String category);
    
    /**
     * Search products by name pattern
     * @param namePattern the search pattern
     * @return List of products matching the pattern
     */
    @Query("SELECT p FROM Product p WHERE LOWER(p.name) LIKE LOWER(CONCAT('%', :namePattern, '%'))")
    List<Product> searchByName(@Param("namePattern") String namePattern);
}


