// Smart Grocery Price Comparator - JavaScript

class GroceryPriceComparator {
    constructor() {
        this.apiBaseUrl = 'http://localhost:8080/api';
        this.initializeEventListeners();
    }

    /**
     * Initialize all event listeners for the application
     */
    initializeEventListeners() {
        // Landing page events
        const getStartedBtn = document.getElementById('get-started-btn');
        if (getStartedBtn) {
            getStartedBtn.addEventListener('click', () => this.navigateToComparison());
        }

        // Comparison page events
        const backToLandingBtn = document.getElementById('back-to-landing');
        if (backToLandingBtn) {
            backToLandingBtn.addEventListener('click', () => this.navigateToLanding());
        }

        const compareBtn = document.getElementById('compare-btn');
        if (compareBtn) {
            compareBtn.addEventListener('click', () => this.comparePrices());
        }

        const clearBtn = document.getElementById('clear-btn');
        if (clearBtn) {
            clearBtn.addEventListener('click', () => this.clearInput());
        }

        const retryBtn = document.getElementById('retry-btn');
        if (retryBtn) {
            retryBtn.addEventListener('click', () => this.comparePrices());
        }

        // Enter key support for textarea
        const productInput = document.getElementById('product-input');
        if (productInput) {
            productInput.addEventListener('keydown', (e) => {
                if (e.ctrlKey && e.key === 'Enter') {
                    this.comparePrices();
                }
            });
        }
    }

    /**
     * Navigate to the comparison page
     */
    navigateToComparison() {
        document.getElementById('landing-page').classList.remove('active');
        document.getElementById('comparison-page').classList.add('active');
        
        // Focus on the input field
        setTimeout(() => {
            const productInput = document.getElementById('product-input');
            if (productInput) {
                productInput.focus();
            }
        }, 100);
    }

    /**
     * Navigate back to the landing page
     */
    navigateToLanding() {
        document.getElementById('comparison-page').classList.remove('active');
        document.getElementById('landing-page').classList.add('active');
        
        // Clear any existing results
        this.hideAllSections();
    }

    /**
     * Clear the product input field
     */
    clearInput() {
        const productInput = document.getElementById('product-input');
        if (productInput) {
            productInput.value = '';
            productInput.focus();
        }
        this.hideAllSections();
    }

    /**
     * Hide all result sections
     */
    hideAllSections() {
        document.getElementById('loading').classList.add('hidden');
        document.getElementById('results-section').classList.add('hidden');
        document.getElementById('error-section').classList.add('hidden');
    }

    /**
     * Show loading indicator
     */
    showLoading() {
        this.hideAllSections();
        document.getElementById('loading').classList.remove('hidden');
    }

    /**
     * Show error section
     */
    showError(message) {
        this.hideAllSections();
        document.getElementById('error-message').textContent = message;
        document.getElementById('error-section').classList.remove('hidden');
    }

    /**
     * Show results section
     */
    showResults(data) {
        this.hideAllSections();
        this.renderResults(data);
        document.getElementById('results-section').classList.remove('hidden');
    }

    /**
     * Compare prices for entered products
     */
    async comparePrices() {
        const productInput = document.getElementById('product-input');
        const productNames = productInput.value
            .split('\n')
            .map(name => name.trim())
            .filter(name => name.length > 0);

        if (productNames.length === 0) {
            this.showError('Please enter at least one product name.');
            return;
        }

        this.showLoading();

        try {
            const response = await fetch(`${this.apiBaseUrl}/compare`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(productNames)
            });

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            const data = await response.json();
            
            if (data.success) {
                this.showResults(data);
            } else {
                this.showError(data.message || 'Failed to compare prices.');
            }
        } catch (error) {
            console.error('Error comparing prices:', error);
            this.showError('Failed to connect to the server. Please check if the backend is running.');
        }
    }

    /**
     * Render the comparison results
     */
    renderResults(data) {
        const resultsTable = document.getElementById('results-table');
        const totalSavings = document.getElementById('total-savings');

        // Update total savings with better formatting
        if (data.totalCostFromCheapestStores) {
            const totalCost = data.totalCostFromCheapestStores.toFixed(0);
            totalSavings.innerHTML = `
                <div style="text-align: center;">
                    <div style="font-size: 1.2rem; font-weight: bold; margin-bottom: 5px;">
                        💰 Total Cost (Cheapest Stores)
                    </div>
                    <div style="font-size: 1.8rem; font-weight: bold; color: #28a745;">
                        ₹${totalCost}
                    </div>
                    <div style="font-size: 0.9rem; color: #666; margin-top: 5px;">
                        When buying from cheapest stores
                    </div>
                </div>
            `;
        } else {
            totalSavings.textContent = 'Total Cost: ₹0';
        }

        // Create results table
        const table = this.createResultsTable(data.productPrices);
        resultsTable.innerHTML = '';
        resultsTable.appendChild(table);
        
        // Add summary section
        this.addSummarySection(data.productPrices);
    }

    /**
     * Create the results table
     */
    createResultsTable(productPrices) {
        const table = document.createElement('table');
        table.className = 'results-table';

        // Get all unique store names
        const storeNames = this.getAllStoreNames(productPrices);
        
        // Create table header
        const headerRow = document.createElement('tr');
        headerRow.innerHTML = `
            <th>Product</th>
            <th>Category</th>
            ${storeNames.map(store => `<th>${store}</th>`).join('')}
            <th>Cheapest Store</th>
        `;
        table.appendChild(headerRow);

        // Create table rows for each product
        productPrices.forEach(product => {
            const row = document.createElement('tr');
            
            let rowHtml = `
                <td><strong>${product.productName}</strong></td>
                <td>${product.productCategory || 'N/A'}</td>
            `;

            // Add price cells for each store
            storeNames.forEach(storeName => {
                const price = product.storePrices[storeName];
                if (price !== undefined) {
                    const isCheapest = storeName === product.cheapestStoreName;
                    const priceClass = isCheapest ? 'cheapest-price' : '';
                    rowHtml += `<td class="${priceClass}">₹${price.toFixed(0)}</td>`;
                } else {
                    rowHtml += '<td class="not-found">N/A</td>';
                }
            });

            // Add cheapest store cell
            if (product.found && product.cheapestStoreName) {
                rowHtml += `<td><strong>${product.cheapestStoreName}</strong></td>`;
            } else {
                rowHtml += '<td class="not-found">Not Found</td>';
            }

            row.innerHTML = rowHtml;
            table.appendChild(row);
        });

        return table;
    }

    /**
     * Get all unique store names from product prices
     */
    getAllStoreNames(productPrices) {
        const storeNames = new Set();
        productPrices.forEach(product => {
            Object.keys(product.storePrices).forEach(storeName => {
                storeNames.add(storeName);
            });
        });
        return Array.from(storeNames).sort();
    }

    /**
     * Add summary section with individual totals and savings
     */
    addSummarySection(productPrices) {
        const resultsTable = document.getElementById('results-table');
        
        // Create summary container
        const summaryContainer = document.createElement('div');
        summaryContainer.className = 'summary-section';
        summaryContainer.style.cssText = `
            margin-top: 30px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            border: 2px solid #e1e5e9;
        `;
        
        // Calculate totals for each store
        const storeNames = this.getAllStoreNames(productPrices);
        const storeTotals = {};
        
        storeNames.forEach(storeName => {
            storeTotals[storeName] = 0;
            productPrices.forEach(product => {
                const price = product.storePrices[storeName];
                if (price !== undefined) {
                    storeTotals[storeName] += price;
                }
            });
        });
        
        // Find cheapest and most expensive totals
        const sortedTotals = Object.entries(storeTotals)
            .filter(([store, total]) => total > 0)
            .sort((a, b) => a[1] - b[1]);
        
        const cheapestTotal = sortedTotals[0];
        const mostExpensiveTotal = sortedTotals[sortedTotals.length - 1];
        const savings = mostExpensiveTotal ? mostExpensiveTotal[1] - cheapestTotal[1] : 0;
        
        // Create summary HTML
        let summaryHTML = `
            <h4 style="margin-bottom: 20px; color: #333; text-align: center;">
                📊 Shopping Summary
            </h4>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
        `;
        
        // Add store totals
        sortedTotals.forEach(([storeName, total], index) => {
            const isCheapest = index === 0;
            const isMostExpensive = index === sortedTotals.length - 1;
            
            let cardStyle = `
                padding: 15px;
                border-radius: 8px;
                text-align: center;
                border: 2px solid #e1e5e9;
                background: white;
            `;
            
            if (isCheapest) {
                cardStyle += `
                    border-color: #28a745;
                    background: linear-gradient(135deg, #d4edda, #c3e6cb);
                `;
            } else if (isMostExpensive) {
                cardStyle += `
                    border-color: #dc3545;
                    background: linear-gradient(135deg, #f8d7da, #f5c6cb);
                `;
            }
            
            summaryHTML += `
                <div style="${cardStyle}">
                    <div style="font-weight: bold; margin-bottom: 5px;">
                        ${isCheapest ? '🏆 ' : ''}${storeName}
                        ${isCheapest ? '(Cheapest)' : ''}
                        ${isMostExpensive ? '(Most Expensive)' : ''}
                    </div>
                    <div style="font-size: 1.2rem; font-weight: bold; color: ${isCheapest ? '#28a745' : isMostExpensive ? '#dc3545' : '#333'};">
                        ₹${total.toFixed(0)}
                    </div>
                </div>
            `;
        });
        
        summaryHTML += `
            </div>
            <div style="margin-top: 20px; text-align: center; padding: 15px; background: linear-gradient(135deg, #28a745, #20c997); color: white; border-radius: 8px;">
                <div style="font-size: 1.1rem; font-weight: bold; margin-bottom: 5px;">
                    💰 Potential Savings
                </div>
                <div style="font-size: 1.5rem; font-weight: bold;">
                    ₹${savings.toFixed(0)}
                </div>
                <div style="font-size: 0.9rem; opacity: 0.9;">
                    By choosing cheapest store over most expensive
                </div>
            </div>
        `;
        
        summaryContainer.innerHTML = summaryHTML;
        
        // Insert after the table
        resultsTable.parentNode.insertBefore(summaryContainer, resultsTable.nextSibling);
    }

    /**
     * Format currency value in Indian Rupees
     */
    formatCurrency(amount) {
        return new Intl.NumberFormat('en-IN', {
            style: 'currency',
            currency: 'INR',
            minimumFractionDigits: 0,
            maximumFractionDigits: 0
        }).format(amount);
    }

    /**
     * Show notification message
     */
    showNotification(message, type = 'info') {
        // Create notification element
        const notification = document.createElement('div');
        notification.className = `notification notification-${type}`;
        notification.textContent = message;
        
        // Style the notification
        Object.assign(notification.style, {
            position: 'fixed',
            top: '20px',
            right: '20px',
            padding: '15px 20px',
            borderRadius: '8px',
            color: '#fff',
            fontWeight: '600',
            zIndex: '1000',
            transform: 'translateX(100%)',
            transition: 'transform 0.3s ease'
        });

        // Set background color based on type
        const colors = {
            success: '#28a745',
            error: '#dc3545',
            warning: '#ffc107',
            info: '#17a2b8'
        };
        notification.style.backgroundColor = colors[type] || colors.info;

        // Add to page
        document.body.appendChild(notification);

        // Animate in
        setTimeout(() => {
            notification.style.transform = 'translateX(0)';
        }, 100);

        // Remove after 3 seconds
        setTimeout(() => {
            notification.style.transform = 'translateX(100%)';
            setTimeout(() => {
                if (notification.parentNode) {
                    notification.parentNode.removeChild(notification);
                }
            }, 300);
        }, 3000);
    }
}

// Initialize the application when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new GroceryPriceComparator();
    
    // Add some sample data to the textarea for demo purposes
    const productInput = document.getElementById('product-input');
    if (productInput && !productInput.value) {
        productInput.value = 'Banana\nMilk\nBread\nEggs\nChicken\nRice\nApple\nPotato\nOnion\nPaneer';
    }
});

// Add some utility functions for better user experience
window.addEventListener('beforeunload', (e) => {
    const productInput = document.getElementById('product-input');
    if (productInput && productInput.value.trim()) {
        e.preventDefault();
        e.returnValue = '';
    }
});

// Handle keyboard shortcuts
document.addEventListener('keydown', (e) => {
    // Ctrl/Cmd + K to focus on search
    if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
        e.preventDefault();
        const productInput = document.getElementById('product-input');
        if (productInput) {
            productInput.focus();
        }
    }
});
