# E-commerce Backend System

A full-featured e-commerce backend built with Spring Boot, Spring Data JPA, and Spring Security.

## 🚀 Features

-   **User Management**: JWT-based authentication and role-based access control (User/Admin).
-   **Product Catalog**: Categorized products with search and filtering capabilities.
-   **Shopping Cart**: Persistent shopping cart for authenticated users.
-   **Order Processing**: Complete flow from cart to order placement with stock management.
-   **Admin Dashboard**: Statistics and system overview for administrators.
-   **API Documentation**: Integrated Swagger/OpenAPI documentation.
-   **Global Exception Handling**: Consistent error responses across all APIs.

## 🛠️ Tech Stack

-   **Java 17**
-   **Spring Boot 2.7.18**
-   **Spring Data JPA (PostgreSQL)**
-   **Spring Security & JWT**
-   **Lombok & ModelMapper**
-   **Docker & Docker Compose**
-   **SpringDoc OpenAPI (Swagger)**

## 📋 Prerequisites

-   JDK 17 or higher
-   Docker and Docker Compose
-   Maven (optional, wrapper included if generated)

## ⚙️ Setup & Installation

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd ecommerce-backend
    ```

2.  **Start the Database**:
    ```bash
    docker-compose up -d
    ```

3.  **Run the Application**:
    ```bash
    ./mvnw spring-boot:run
    ```
    *Note: The application will automatically create the database schema and populate initial roles and demo data from `data.sql`.*

## 📖 API Documentation

Once the application is running, you can access the Swagger UI at:
`http://localhost:8080/swagger-ui/index.html`

## 🔐 Security

-   **Public Endpoints**: `/api/auth/**`, `/api/products/**` (GET), `/api/categories/**` (GET).
-   **Authenticated Endpoints**: `/api/cart/**`, `/api/orders/**`.
-   **Admin Endpoints**: `/api/admin/**`.

To access protected endpoints, include the JWT token in the `Authorization` header:
`Authorization: Bearer <your_token>`

## 📁 Project Structure

```
ecommerce-backend/
├── src/main/java/com/ecommerce/
│   ├── config/        # Spring configuration
│   ├── controller/    # REST controllers
│   ├── dto/           # Data Transfer Objects
│   ├── exception/     # Custom exceptions & Global handler
│   ├── model/         # JPA entities
│   ├── repository/    # Spring Data JPA interfaces
│   ├── security/      # Security & JWT implementation
│   └── service/       # Business logic
├── src/main/resources/
│   ├── application.yml  # Main configuration
│   └── data.sql         # Initial data
└── docker-compose.yml   # Database setup
```
