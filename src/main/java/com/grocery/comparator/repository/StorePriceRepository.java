package com.grocery.comparator.repository;

import com.grocery.comparator.entity.StorePrice;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository interface for StorePrice entity
 * 
 * Provides CRUD operations and custom query methods for price comparison.
 */
@Repository
public interface StorePriceRepository extends JpaRepository<StorePrice, Long> {
    
    /**
     * Find all prices for a specific product across all stores
     * @param productId the product ID
     * @return List of store prices for the product
     */
    @Query("SELECT sp FROM StorePrice sp WHERE sp.product.id = :productId AND sp.isAvailable = true")
    List<StorePrice> findByProductId(@Param("productId") Long productId);
    
    /**
     * Find all prices for a specific store
     * @param storeId the store ID
     * @return List of store prices for the store
     */
    @Query("SELECT sp FROM StorePrice sp WHERE sp.store.id = :storeId AND sp.isAvailable = true")
    List<StorePrice> findByStoreId(@Param("storeId") Long storeId);
    
    /**
     * Find price for a specific product at a specific store
     * @param storeId the store ID
     * @param productId the product ID
     * @return StorePrice entity if found, null otherwise
     */
    @Query("SELECT sp FROM StorePrice sp WHERE sp.store.id = :storeId AND sp.product.id = :productId AND sp.isAvailable = true")
    StorePrice findByStoreIdAndProductId(@Param("storeId") Long storeId, @Param("productId") Long productId);
    
    /**
     * Find all available prices across all stores
     * @return List of all available store prices
     */
    @Query("SELECT sp FROM StorePrice sp WHERE sp.isAvailable = true ORDER BY sp.product.name, sp.price")
    List<StorePrice> findAllAvailablePrices();
    
    /**
     * Find cheapest price for a specific product
     * @param productId the product ID
     * @return StorePrice with the lowest price for the product
     */
    @Query("SELECT sp FROM StorePrice sp WHERE sp.product.id = :productId AND sp.isAvailable = true ORDER BY sp.price ASC")
    List<StorePrice> findCheapestPriceForProduct(@Param("productId") Long productId);
}


