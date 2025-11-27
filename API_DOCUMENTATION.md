# Smart Cashier API Documentation

This document provides information about the RESTful API endpoints for the Smart Cashier application with AI-powered product recommendations.

## Base URL

All API endpoints are prefixed with `/api`. For example: `http://localhost:8000/api/categories`

## Authentication

Currently, the API doesn't require authentication for testing purposes. In production, you should implement authentication using Laravel Sanctum or Passport.

## Endpoints

### Categories

- `GET /api/categories` - Get all categories
- `POST /api/categories` - Create a new category
- `GET /api/categories/{id}` - Get a specific category
- `PUT /api/categories/{id}` - Update a specific category
- `DELETE /api/categories/{id}` - Delete a specific category

### Customers

- `GET /api/customers` - Get all customers
- `POST /api/customers` - Create a new customer
- `GET /api/customers/{id}` - Get a specific customer
- `PUT /api/customers/{id}` - Update a specific customer
- `DELETE /api/customers/{id}` - Delete a specific customer

### Products

- `GET /api/products` - Get all products
- `POST /api/products` - Create a new product
- `GET /api/products/{id}` - Get a specific product
- `PUT /api/products/{id}` - Update a specific product
- `DELETE /api/products/{id}` - Delete a specific product
- `PUT /api/products/{id}/stock` - Update product stock

### Transactions

- `GET /api/transactions` - Get all transactions
- `POST /api/transactions` - Create a new transaction
- `GET /api/transactions/{id}` - Get a specific transaction
- `PUT /api/transactions/{id}` - Update a specific transaction
- `DELETE /api/transactions/{id}` - Delete a specific transaction

### Promos

- `GET /api/promos` - Get all promos
- `POST /api/promos` - Create a new promo
- `GET /api/promos/{id}` - Get a specific promo
- `PUT /api/promos/{id}` - Update a specific promo
- `DELETE /api/promos/{id}` - Delete a specific promo
- `GET /api/promos-active` - Get active promos

### Product Bundles

- `GET /api/bundles` - Get all product bundles
- `POST /api/bundles` - Create a new product bundle
- `GET /api/bundles/{id}` - Get a specific product bundle
- `PUT /api/bundles/{id}` - Update a specific product bundle
- `DELETE /api/bundles/{id}` - Delete a specific product bundle

### AI Recommendations

- `GET /api/recommendations/customer/{customerId}` - Get recommendations based on customer purchase history
- `GET /api/recommendations/product/{productId}` - Get recommendations based on currently viewed product
- `GET /api/recommendations/high-margin` - Get recommendations for high margin products
- `GET /api/recommendations/promo` - Get recommendations for products on promo
- `GET /api/recommendations/expiring-soon` - Get recommendations for products nearing expiration
- `GET /api/recommendations/time-of-day` - Get recommendations based on time of day

## Example Requests

### Get all categories
```bash
curl -X GET http://localhost:8000/api/categories
```

### Create a new product
```bash
curl -X POST http://localhost:8000/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "category_id": 1,
    "name": "Sample Product",
    "barcode": "1234567890128",
    "price": 10000,
    "cost_price": 7000,
    "stock": 20,
    "expire_date": "2027-12-31"
  }'
```

### Create a new transaction
```bash
curl -X POST http://localhost:8000/api/transactions \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "user_id": 1,
    "payment_method": "cash",
    "items": [
      {
        "product_id": 1,
        "quantity": 2,
        "price": 3500
      }
    ]
  }'
```

### Get AI recommendations for a customer
```bash
curl -X GET http://localhost:8000/api/recommendations/customer/1
```

## Response Format

All API responses follow a consistent format:

```json
{
  "success": true,
  "data": {},
  "message": "Description of the operation"
}
```

In case of errors:

```json
{
  "success": false,
  "message": "Error description",
  "data": {}
}
```

## Data Models

### Category
- id (integer)
- name (string)
- created_at (timestamp)
- updated_at (timestamp)

### Customer
- id (integer)
- name (string)
- phone (string)
- level (enum: Bronze, Silver, Gold)
- created_at (timestamp)
- updated_at (timestamp)

### Product
- id (integer)
- category_id (integer)
- name (string)
- barcode (string)
- price (decimal)
- cost_price (decimal)
- stock (integer)
- expire_date (date, nullable)
- created_at (timestamp)
- updated_at (timestamp)

### Transaction
- id (integer)
- customer_id (integer, nullable)
- user_id (integer)
- total_amount (decimal)
- payment_method (enum: cash, qris, transfer)
- created_at (timestamp)
- updated_at (timestamp)

### Transaction Item
- id (integer)
- transaction_id (integer)
- product_id (integer)
- quantity (integer)
- price (decimal)
- subtotal (decimal)
- created_at (timestamp)
- updated_at (timestamp)

### Promo
- id (integer)
- product_id (integer)
- discount_percent (integer)
- start_date (date)
- end_date (date)
- created_at (timestamp)
- updated_at (timestamp)

### Product Bundle
- id (integer)
- bundle_name (string)
- created_at (timestamp)
- updated_at (timestamp)

### Product Bundle Item
- id (integer)
- bundle_id (integer)
- product_id (integer)
- created_at (timestamp)
- updated_at (timestamp)