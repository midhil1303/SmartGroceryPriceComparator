package com.grocery.comparator.service;

import com.grocery.comparator.dto.PriceComparisonResponse;
import com.grocery.comparator.dto.ProductPriceInfo;
import com.grocery.comparator.dto.StorePriceInfo;
import com.grocery.comparator.dto.StorePricesResponse;
import com.grocery.comparator.entity.Product;
import com.grocery.comparator.entity.Store;
import com.grocery.comparator.entity.StorePrice;
import com.grocery.comparator.repository.ProductRepository;
import com.grocery.comparator.repository.StorePriceRepository;
import com.grocery.comparator.repository.StoreRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service class for price comparison operations
 * 
 * Handles business logic for comparing prices across stores,
 * finding cheapest stores, and calculating total costs.
 */
@Service
public class PriceComparisonService {
    
    @Autowired
    private ProductRepository productRepository;
    
    @Autowired
    private StoreRepository storeRepository;
    
    @Autowired
    private StorePriceRepository storePriceRepository;
    
    /**
     * Get all product prices across all stores
     * @return StorePricesResponse containing all store prices
     */
    public StorePricesResponse getAllStorePrices() {
        try {
            List<StorePrice> allPrices = storePriceRepository.findAllAvailablePrices();
            List<StorePriceInfo> storePriceInfos = allPrices.stream()
                    .map(this::convertToStorePriceInfo)
                    .collect(Collectors.toList());
            
            return new StorePricesResponse(storePriceInfos, 
                                         "Successfully retrieved all store prices", 
                                         true);
        } catch (Exception e) {
            return new StorePricesResponse(new ArrayList<>(), 
                                         "Error retrieving store prices: " + e.getMessage(), 
                                         false);
        }
    }
    
    /**
     * Compare prices for a list of product names
     * @param productNames list of product names to compare
     * @return PriceComparisonResponse with comparison results
     */
    public PriceComparisonResponse comparePrices(List<String> productNames) {
        try {
            List<ProductPriceInfo> productPriceInfos = new ArrayList<>();
            BigDecimal totalCostFromCheapestStores = BigDecimal.ZERO;
            
            for (String productName : productNames) {
                ProductPriceInfo productPriceInfo = getProductPriceInfo(productName.trim());
                productPriceInfos.add(productPriceInfo);
                
                if (productPriceInfo.isFound() && productPriceInfo.getCheapestPrice() != null) {
                    totalCostFromCheapestStores = totalCostFromCheapestStores.add(productPriceInfo.getCheapestPrice());
                }
            }
            
            String message = "Successfully compared prices for " + productNames.size() + " products";
            return new PriceComparisonResponse(productPriceInfos, 
                                             totalCostFromCheapestStores, 
                                             message, 
                                             true);
        } catch (Exception e) {
            return new PriceComparisonResponse(new ArrayList<>(), 
                                             BigDecimal.ZERO, 
                                             "Error comparing prices: " + e.getMessage(), 
                                             false);
        }
    }
    
    /**
     * Get price information for a single product across all stores
     * @param productName the name of the product
     * @return ProductPriceInfo containing price details
     */
    private ProductPriceInfo getProductPriceInfo(String productName) {
        // Find product by name (case-insensitive)
        Product product = productRepository.findByNameIgnoreCase(productName);
        
        if (product == null) {
            return new ProductPriceInfo(productName, null, null, 
                                      new HashMap<>(), null, null, false);
        }
        
        // Get all prices for this product
        List<StorePrice> productPrices = storePriceRepository.findByProductId(product.getId());
        
        if (productPrices.isEmpty()) {
            return new ProductPriceInfo(product.getName(), product.getCategory(), product.getUnit(),
                                      new HashMap<>(), null, null, false);
        }
        
        // Create map of store names to prices
        Map<String, BigDecimal> storePrices = new HashMap<>();
        String cheapestStoreName = null;
        BigDecimal cheapestPrice = null;
        
        for (StorePrice storePrice : productPrices) {
            String storeName = storePrice.getStore().getName();
            BigDecimal price = storePrice.getPrice();
            
            storePrices.put(storeName, price);
            
            // Find cheapest price
            if (cheapestPrice == null || price.compareTo(cheapestPrice) < 0) {
                cheapestPrice = price;
                cheapestStoreName = storeName;
            }
        }
        
        return new ProductPriceInfo(product.getName(), product.getCategory(), product.getUnit(),
                                  storePrices, cheapestStoreName, cheapestPrice, true);
    }
    
    /**
     * Convert StorePrice entity to StorePriceInfo DTO
     * @param storePrice the StorePrice entity
     * @return StorePriceInfo DTO
     */
    private StorePriceInfo convertToStorePriceInfo(StorePrice storePrice) {
        return new StorePriceInfo(
                storePrice.getStore().getName(),
                storePrice.getProduct().getName(),
                storePrice.getProduct().getCategory(),
                storePrice.getProduct().getUnit(),
                storePrice.getPrice(),
                storePrice.getIsAvailable()
        );
    }
}


