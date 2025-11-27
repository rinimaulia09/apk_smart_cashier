# Application Structure

```mermaid
graph TD
    A[Smart Cashier App] --> B[Dashboard]
    A --> C[POS System]
    A --> D[Products]
    A --> E[Customers]
    A --> F[Transactions]
    
    B --> B1[Stats Cards]
    B --> B2[Quick Actions]
    
    C --> C1[Product Search]
    C --> C2[Cart Management]
    C --> C3[Checkout]
    
    D --> D1[Product List]
    D --> D2[Product Search]
    D --> D3[Add/Edit Product]
    
    E --> E1[Customer List]
    E --> E2[Customer Search]
    E --> E3[Add/Edit Customer]
    
    F --> F1[Transaction List]
    F --> F2[Transaction Search]
    
    G[Backend API] --> A
    G --> H[Categories]
    G --> I[Products API]
    G --> J[Customers API]
    G --> K[Transactions API]
    G --> L[Promos API]
    G --> M[AI Recommendations]
```