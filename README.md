# Smart Cashier Application

A modern, attractive Flutter-based Point of Sale (POS) application with a blue color theme, integrated with a backend API for a smart cashier system.

## Features

- Dashboard with sales statistics
- Point of Sale (POS) system
- Product management
- Customer management
- Transaction history
- AI-powered product recommendations (to be implemented)

## Screenshots

![Dashboard](screenshots/dashboard.png)
![POS](screenshots/pos.png)
![Products](screenshots/products.png)
![Customers](screenshots/customers.png)
![Transactions](screenshots/transactions.png)

## Tech Stack

- **Frontend**: Flutter/Dart
- **Backend**: Laravel PHP (separate project)
- **API**: RESTful API endpoints

## Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```

2. Navigate to the project directory:
   ```bash
   cd apk_smart_cashier
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the application:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # Entry point
├── screens/                  # UI screens
│   ├── dashboard_screen.dart # Dashboard/home screen
│   ├── pos_screen.dart       # Point of Sale screen
│   ├── products_screen.dart  # Product management screen
│   ├── customers_screen.dart # Customer management screen
│   └── transactions_screen.dart # Transaction history screen
├── models/                   # Data models
│   ├── category.dart         # Category model
│   ├── customer.dart         # Customer model
│   ├── product.dart          # Product model
│   ├── promo.dart            # Promo model
│   └── transaction.dart      # Transaction model
├── services/                 # API services
│   └── api_service.dart      # API service class
└── widgets/                  # Reusable widgets
    ├── custom_app_bar.dart   # Custom app bar
    ├── product_card.dart     # Product card widget
    └── stats_card.dart       # Statistics card widget
```

## API Integration

The application integrates with a backend API with the following endpoints:

### Base URL
```
http://localhost:8000/api
```

### Endpoints
- **Categories**: `/api/categories`
- **Customers**: `/api/customers`
- **Products**: `/api/products`
- **Transactions**: `/api/transactions`
- **Promos**: `/api/promos`
- **AI Recommendations**: `/api/recommendations/*`

## Color Theme

The application uses a modern blue color theme:
- Primary: `Colors.blue`
- Secondary: Various shades of blue, green, purple, and orange for different sections

## Development

To contribute to this project:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## Backend API Documentation

For detailed API documentation, refer to the [API_DOCUMENTATION.md](API_DOCUMENTATION.md) file.

## License

This project is licensed under the MIT License.