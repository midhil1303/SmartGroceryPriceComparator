package com.grocery.comparator.repository;

import com.grocery.comparator.entity.Store;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for Store entity
 * 
 * Provides CRUD operations and custom query methods for Store management.
 */
@Repository
public interface StoreRepository extends JpaRepository<Store, Long> {
    
    /**
     * Find a store by its name
     * @param name the store name
     * @return Store entity if found, null otherwise
     */
    Store findByName(String name);
    
    /**
     * Check if a store exists by name
     * @param name the store name
     * @return true if store exists, false otherwise
     */
    boolean existsByName(String name);
}


