package com.grocery.comparator.config;

import com.grocery.comparator.entity.Product;
import com.grocery.comparator.entity.Store;
import com.grocery.comparator.entity.StorePrice;
import com.grocery.comparator.repository.ProductRepository;
import com.grocery.comparator.repository.StorePriceRepository;
import com.grocery.comparator.repository.StoreRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

/**
 * Data Initialization Component
 * 
 * This component automatically populates the H2 database with Indian grocery data
 * when the application starts. It runs after the application context is loaded.
 */
@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private StoreRepository storeRepository;

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private StorePriceRepository storePriceRepository;

    @Override
    public void run(String... args) throws Exception {
        // Only initialize if no data exists
        if (storeRepository.count() == 0) {
            initializeData();
        }
    }

    private void initializeData() {
        System.out.println("Initializing Indian grocery data...");

        // Create Indian stores
        Store bigBazaar = createStore("Big Bazaar", "Phoenix Mall, Mumbai", "India's largest hypermarket chain");
        Store relianceFresh = createStore("Reliance Fresh", "Select City Walk, Delhi", "Modern grocery store");
        Store dmart = createStore("DMart", "Forum Mall, Bangalore", "Value retail chain");
        Store more = createStore("More", "Inorbit Mall, Hyderabad", "Aditya Birla Group's retail chain");
        Store spencers = createStore("Spencer's", "City Centre, Kolkata", "Premium grocery store");
        Store starBazaar = createStore("Star Bazaar", "Metro Walk, Pune", "Tata Group's hypermarket");
        Store hyperCity = createStore("HyperCity", "Ambience Mall, Gurgaon", "Large format store");

        // Create Indian products
        Product banana = createProduct("Banana", "Fruits", "Fresh yellow bananas", "kg");
        Product milk = createProduct("Milk", "Dairy", "Fresh cow milk", "liter");
        Product bread = createProduct("Bread", "Bakery", "White sandwich bread", "packet");
        Product eggs = createProduct("Eggs", "Dairy", "Farm fresh eggs", "dozen");
        Product chicken = createProduct("Chicken", "Meat", "Fresh chicken pieces", "kg");
        Product rice = createProduct("Rice", "Grains", "Basmati rice", "kg");
        Product apple = createProduct("Apple", "Fruits", "Red delicious apples", "kg");
        Product potato = createProduct("Potato", "Vegetables", "Fresh potatoes", "kg");
        Product onion = createProduct("Onion", "Vegetables", "Fresh onions", "kg");
        Product paneer = createProduct("Paneer", "Dairy", "Fresh cottage cheese", "250g");

        // Create store prices (Indian Rupees)
        createStorePrices(bigBazaar, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("45"), new BigDecimal("65"), new BigDecimal("35"), new BigDecimal("60"),
                new BigDecimal("180"), new BigDecimal("85"), new BigDecimal("120"), new BigDecimal("25"),
                new BigDecimal("30"), new BigDecimal("80"));

        createStorePrices(relianceFresh, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("50"), new BigDecimal("70"), new BigDecimal("40"), new BigDecimal("65"),
                new BigDecimal("195"), new BigDecimal("95"), new BigDecimal("135"), new BigDecimal("28"),
                new BigDecimal("35"), new BigDecimal("90"));

        createStorePrices(dmart, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("42"), new BigDecimal("62"), new BigDecimal("32"), new BigDecimal("58"),
                new BigDecimal("175"), new BigDecimal("80"), new BigDecimal("115"), new BigDecimal("23"),
                new BigDecimal("28"), new BigDecimal("75"));

        createStorePrices(more, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("48"), new BigDecimal("68"), new BigDecimal("38"), new BigDecimal("63"),
                new BigDecimal("185"), new BigDecimal("90"), new BigDecimal("125"), new BigDecimal("26"),
                new BigDecimal("32"), new BigDecimal("85"));

        createStorePrices(spencers, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("55"), new BigDecimal("75"), new BigDecimal("45"), new BigDecimal("70"),
                new BigDecimal("210"), new BigDecimal("110"), new BigDecimal("150"), new BigDecimal("32"),
                new BigDecimal("40"), new BigDecimal("100"));

        createStorePrices(starBazaar, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("46"), new BigDecimal("66"), new BigDecimal("36"), new BigDecimal("61"),
                new BigDecimal("182"), new BigDecimal("87"), new BigDecimal("122"), new BigDecimal("24"),
                new BigDecimal("29"), new BigDecimal("82"));

        createStorePrices(hyperCity, banana, milk, bread, eggs, chicken, rice, apple, potato, onion, paneer,
                new BigDecimal("52"), new BigDecimal("72"), new BigDecimal("42"), new BigDecimal("67"),
                new BigDecimal("190"), new BigDecimal("100"), new BigDecimal("140"), new BigDecimal("30"),
                new BigDecimal("37"), new BigDecimal("95"));

        System.out.println("Indian grocery data initialized successfully!");
        System.out.println("Stores: " + storeRepository.count());
        System.out.println("Products: " + productRepository.count());
        System.out.println("Store Prices: " + storePriceRepository.count());
    }

    private Store createStore(String name, String location, String description) {
        Store store = new Store(name, location, description);
        return storeRepository.save(store);
    }

    private Product createProduct(String name, String category, String description, String unit) {
        Product product = new Product(name, category, description, unit);
        return productRepository.save(product);
    }

    private void createStorePrices(Store store, Product banana, Product milk, Product bread, Product eggs,
                                 Product chicken, Product rice, Product apple, Product potato, Product onion,
                                 Product paneer, BigDecimal bananaPrice, BigDecimal milkPrice, BigDecimal breadPrice,
                                 BigDecimal eggsPrice, BigDecimal chickenPrice, BigDecimal ricePrice,
                                 BigDecimal applePrice, BigDecimal potatoPrice, BigDecimal onionPrice,
                                 BigDecimal paneerPrice) {
        
        storePriceRepository.save(new StorePrice(store, banana, bananaPrice));
        storePriceRepository.save(new StorePrice(store, milk, milkPrice));
        storePriceRepository.save(new StorePrice(store, bread, breadPrice));
        storePriceRepository.save(new StorePrice(store, eggs, eggsPrice));
        storePriceRepository.save(new StorePrice(store, chicken, chickenPrice));
        storePriceRepository.save(new StorePrice(store, rice, ricePrice));
        storePriceRepository.save(new StorePrice(store, apple, applePrice));
        storePriceRepository.save(new StorePrice(store, potato, potatoPrice));
        storePriceRepository.save(new StorePrice(store, onion, onionPrice));
        storePriceRepository.save(new StorePrice(store, paneer, paneerPrice));
    }
}


