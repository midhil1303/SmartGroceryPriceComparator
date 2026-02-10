# 🚀 **ONE-CLICK AUTOMATED SETUP**

## **Super Easy Setup - Just Double Click!**

### **🎯 For Complete Beginners:**

1. **Double-click `start.bat`**
2. **Wait for setup to complete** (5-10 minutes)
3. **Open browser to `http://localhost:8080`**
4. **Start comparing grocery prices!**

That's it! 🎉

---

## **🔧 What the Automated Setup Does:**

### **✅ Automatic MySQL Installation**
- Downloads and installs MySQL 8.0
- Configures MySQL service
- Sets up root user

### **✅ Automatic Database Setup**
- Creates `grocery_comparator` database
- Imports schema and tables
- Loads Indian grocery data (7 stores, 20 products)

### **✅ Automatic Application Configuration**
- Updates database connection settings
- Configures Spring Boot properties
- Sets up Indian Rupee (₹) currency display

### **✅ Automatic Application Launch**
- Starts Spring Boot server
- Opens web application
- Ready to use immediately

---

## **🏪 Indian Stores Included:**

- **Big Bazaar** - Competitive prices
- **Reliance Fresh** - Modern grocery store
- **DMart** - Value retail chain (usually cheapest)
- **More** - Mid-range pricing
- **Spencer's** - Premium store
- **Star Bazaar** - Tata Group hypermarket
- **HyperCity** - Large format store

---

## **🛒 Indian Products Included:**

- **Fruits:** Banana, Apple
- **Dairy:** Milk, Eggs, Paneer, Curd, Ghee
- **Grains:** Rice, Atta (Wheat Flour)
- **Vegetables:** Potato, Onion, Tomato, Green Chilies
- **Spices:** Turmeric Powder, Cumin Seeds, Coriander Powder
- **Others:** Bread, Chicken, Coconut Oil, Dal (Lentils)

---

## **💰 Price Range Examples:**

| Product | Cheapest (DMart) | Most Expensive (Spencer's) |
|---------|------------------|----------------------------|
| Banana | ₹42/kg | ₹55/kg |
| Milk | ₹62/liter | ₹75/liter |
| Bread | ₹32/packet | ₹45/packet |
| Eggs | ₹58/dozen | ₹70/dozen |
| Chicken | ₹175/kg | ₹210/kg |

---

## **🎮 How to Use:**

1. **Open the application** at `http://localhost:8080`
2. **Click "Get Started"**
3. **Enter product names** (one per line):
   ```
   Banana
   Milk
   Bread
   Eggs
   Chicken
   ```
4. **Click "Compare Prices"**
5. **See results** with cheapest stores highlighted in green
6. **View total cost** when buying from cheapest stores

---

## **🛠️ Advanced Options:**

### **PowerShell Setup (More Features):**
```powershell
# Run with specific MySQL password
.\auto-setup.ps1 -MySQLPassword "your_password"

# Skip MySQL installation
.\auto-setup.ps1 -SkipMySQLInstall

# Skip database setup
.\auto-setup.ps1 -SkipDatabaseSetup
```

### **Manual Setup (If Needed):**
```bash
# Run individual scripts
setup-indian-database.bat
mvn spring-boot:run
```

---

## **🔍 Troubleshooting:**

### **If Setup Fails:**
1. **Run as Administrator** (Right-click → "Run as administrator")
2. **Check Internet Connection** (needed for MySQL download)
3. **Disable Antivirus** temporarily (may block MySQL installation)
4. **Use Manual Setup** if automated fails

### **If Application Won't Start:**
1. **Check MySQL is running** (Services.msc → MySQL80)
2. **Verify database exists** (MySQL Workbench)
3. **Check port 8080** is not in use

### **If Prices Don't Show:**
1. **Check database connection** in application logs
2. **Verify sample data** is loaded
3. **Try different product names**

---

## **📱 Features:**

- **Responsive Design** - Works on mobile, tablet, desktop
- **Real-time Comparison** - Instant price comparison
- **Cheapest Highlighting** - Green highlighting for best deals
- **Total Cost Calculation** - See total savings
- **Indian Currency** - All prices in ₹ (Indian Rupees)
- **Modern UI** - Beautiful, user-friendly interface

---

## **🎯 Quick Test:**

After setup, try these products:
```
Banana
Milk
Bread
Eggs
Chicken
Rice
Apple
Potato
Onion
Paneer
```

You should see DMart as the cheapest store for most products! 🏆

---

**Happy Shopping and Saving! 🛒💰**


