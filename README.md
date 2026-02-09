# Smart Grocery Price Comparator

A full-stack web application that allows users to compare grocery prices across multiple stores, find the cheapest options, and calculate total savings.

## 🚀 Features

### Frontend
- **Landing Page**: Beautiful landing page with "Get Started" button
- **Price Comparison**: Interactive interface to enter grocery items
- **Results Display**: Table showing prices across all stores
- **Cheapest Highlighting**: Automatically highlights the cheapest store per product
- **Total Cost Calculation**: Shows total cost when buying from cheapest stores
- **Responsive Design**: Works on desktop, tablet, and mobile devices

### Backend
- **RESTful API**: Spring Boot REST API with proper error handling
- **GET /api/stores/prices**: Fetch all product prices across all stores
- **POST /api/compare**: Compare prices for specific products
- **Cheapest Store Logic**: Automatically finds cheapest store per product
- **Total Cost Calculation**: Calculates total cost from cheapest stores

### Database
- **MySQL Database**: Robust relational database design
- **Sample Data**: Pre-populated with realistic grocery prices
- **Optimized Queries**: Indexed for fast price comparisons

## 🛠️ Technology Stack

- **Backend**: Java 17, Spring Boot 3.2.0, Spring Data JPA
- **Database**: MySQL 8.0
- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Build Tool**: Maven
- **Styling**: Custom CSS with responsive design

## 📋 Prerequisites

Before running the application, make sure you have:

- **Java 17** or higher
- **Maven 3.6+**
- **MySQL 8.0** or higher
- **Git** (for cloning the repository)

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd smart-grocery-price-comparator
```

### 2. Database Setup

#### Create Database and User
```sql
-- Connect to MySQL as root
mysql -u root -p

-- Create database
CREATE DATABASE grocery_comparator;

-- Create user (optional, you can use root)
CREATE USER 'grocery_user'@'localhost' IDENTIFIED BY 'grocery_password';
GRANT ALL PRIVILEGES ON grocery_comparator.* TO 'grocery_user'@'localhost';
FLUSH PRIVILEGES;
```

#### Import Schema and Sample Data
```bash
# Import database schema
mysql -u root -p grocery_comparator < database/schema.sql

# Import sample data
mysql -u root -p grocery_comparator < database/sample_data.sql
```

### 3. Configure Application

Update `src/main/resources/application.properties` with your database credentials:

```properties
# Update these values according to your MySQL setup
spring.datasource.username=root
spring.datasource.password=your_mysql_password
```

### 4. Run the Application

#### Option 1: Using Maven
```bash
mvn spring-boot:run
```

#### Option 2: Using IDE
- Import the project into your IDE (IntelliJ IDEA, Eclipse, VS Code)
- Run the `SmartGroceryPriceComparatorApplication.java` main class

### 5. Access the Application

- **Frontend**: Open your browser and go to `http://localhost:8080`
- **API Health Check**: `http://localhost:8080/api/health`

## 📊 Sample Data

The application comes with sample data including:

### Stores
- Walmart
- Target  
- Kroger
- Whole Foods
- Safeway

### Products
- Bananas, Milk, Bread, Eggs, Chicken Breast
- Rice, Apples, Potatoes, Onions, Cheese
- Tomatoes, Orange Juice, Cereal, Yogurt, Pasta

### Price Ranges
- Products priced competitively across stores
- Whole Foods typically has higher prices
- Walmart usually offers the lowest prices

## 🔧 API Endpoints

### GET /api/stores/prices
Returns all product prices across all stores.

**Response Example:**
```json
{
  "storePrices": [
    {
      "storeName": "Walmart",
      "productName": "Bananas",
      "productCategory": "Fruits",
      "productUnit": "lb",
      "price": 0.58,
      "isAvailable": true
    }
  ],
  "message": "Successfully retrieved all store prices",
  "success": true
}
```

### POST /api/compare
Compare prices for a list of products.

**Request Body:**
```json
["Bananas", "Milk", "Bread"]
```

**Response Example:**
```json
{
  "productPrices": [
    {
      "productName": "Bananas",
      "productCategory": "Fruits",
      "productUnit": "lb",
      "storePrices": {
        "Walmart": 0.58,
        "Target": 0.68,
        "Kroger": 0.62
      },
      "cheapestStoreName": "Walmart",
      "cheapestPrice": 0.58,
      "found": true
    }
  ],
  "totalCostFromCheapestStores": 5.44,
  "message": "Successfully compared prices for 3 products",
  "success": true
}
```

### GET /api/health
Health check endpoint.

**Response:**
```
Smart Grocery Price Comparator API is running!
```

## 🎨 Frontend Features

### Landing Page
- Modern, responsive design
- Feature highlights
- Call-to-action button
- Animated illustrations

### Comparison Page
- Clean, intuitive interface
- Textarea for product input
- Real-time price comparison
- Results table with highlighting
- Total cost calculation
- Error handling and loading states

### Responsive Design
- Mobile-first approach
- Tablet and desktop optimized
- Touch-friendly interface
- Accessible design

## 🗄️ Database Schema

### Tables

#### stores
- `id` (BIGINT, Primary Key)
- `name` (VARCHAR(100), Unique)
- `location` (VARCHAR(200))
- `description` (TEXT)

#### products
- `id` (BIGINT, Primary Key)
- `name` (VARCHAR(200))
- `category` (VARCHAR(100))
- `description` (TEXT)
- `unit` (VARCHAR(50))

#### store_prices
- `id` (BIGINT, Primary Key)
- `store_id` (BIGINT, Foreign Key)
- `product_id` (BIGINT, Foreign Key)
- `price` (DECIMAL(10,2))
- `last_updated` (TIMESTAMP)
- `is_available` (BOOLEAN)

## 🔧 Configuration

### Application Properties
```properties
# Server Configuration
server.port=8080

# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/grocery_comparator
spring.datasource.username=root
spring.datasource.password=password

# JPA Configuration
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true

# CORS Configuration
spring.web.cors.allowed-origins=http://localhost:3000,http://127.0.0.1:3000
```

## 🧪 Testing

### Manual Testing
1. Start the application
2. Open `http://localhost:8080`
3. Click "Get Started"
4. Enter product names (one per line)
5. Click "Compare Prices"
6. Verify results and cheapest store highlighting

### API Testing
Use tools like Postman or curl:

```bash
# Test health endpoint
curl http://localhost:8080/api/health

# Test price comparison
curl -X POST http://localhost:8080/api/compare \
  -H "Content-Type: application/json" \
  -d '["Bananas", "Milk", "Bread"]'
```

## 🚨 Troubleshooting

### Common Issues

#### Database Connection Error
```
Error: Could not create connection to database server
```
**Solution**: 
- Verify MySQL is running
- Check database credentials in `application.properties`
- Ensure database exists

#### Port Already in Use
```
Error: Port 8080 was already in use
```
**Solution**: 
- Change port in `application.properties`
- Or kill the process using port 8080

#### CORS Issues
```
Error: CORS policy blocked the request
```
**Solution**: 
- Check CORS configuration in `application.properties`
- Ensure frontend URL is in allowed origins

### Logs
Check application logs for detailed error information:
```bash
tail -f logs/application.log
```

## 📈 Performance Considerations

- Database indexes on frequently queried columns
- Efficient JPA queries with proper joins
- Frontend caching for better user experience
- Responsive design for optimal loading

## 🔒 Security Notes

- Database credentials should be externalized in production
- CORS should be configured for specific domains
- Input validation on both frontend and backend
- SQL injection protection through JPA

## 📝 Development Notes

### Code Structure
```
src/
├── main/
│   ├── java/com/grocery/comparator/
│   │   ├── entity/          # JPA entities
│   │   ├── repository/      # Data repositories
│   │   ├── service/         # Business logic
│   │   ├── controller/      # REST controllers
│   │   └── dto/            # Data transfer objects
│   └── resources/
│       ├── static/         # Frontend files
│       └── application.properties
└── database/              # SQL scripts
```

### Key Design Patterns
- **Repository Pattern**: Data access abstraction
- **DTO Pattern**: Clean API responses
- **Service Layer**: Business logic separation
- **RESTful Design**: Standard HTTP methods

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

If you encounter any issues or have questions:

1. Check the troubleshooting section
2. Review the logs for error details
3. Create an issue with detailed information
4. Include your environment details (OS, Java version, MySQL version)

---

**Happy Shopping and Saving! 🛒💰**


