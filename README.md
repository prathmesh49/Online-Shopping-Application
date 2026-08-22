<h1 align="center">ShopKaro Online Shopping API</h1>

<p align="center">
  <img src="https://i.postimg.cc/mD0c26cT/logo.jpg" alt="ShopKaro logo" style="width: 80%; height: 350px; border: 2px solid darkred;">
</p>

ShopKaro is an online shopping application built with Spring Boot. The backend provides REST APIs for customers, administrators, products, categories, carts, addresses, orders, login, and logout. A static HTML, CSS, Bootstrap, and JavaScript frontend is included in the `Shop Karo Frontend` directory.

## Contents

- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Running the API](#running-the-api)
- [API Documentation](#api-documentation)
- [Authentication](#authentication)
- [Request Models](#request-models)
- [Response and Error Handling](#response-and-error-handling)
- [Known Limitations](#known-limitations)

## Technology Stack

### Backend

- Java 21
- Spring Boot 3.2
- Spring Web
- Spring Data JPA and Hibernate
- Spring Validation
- Maven
- H2 for local development
- MySQL connector for MySQL deployments
- Springdoc OpenAPI / Swagger UI

### Frontend

- HTML
- CSS
- Bootstrap
- JavaScript

## Project Structure

```text
OnlineShoppingApp/
  src/main/java/com/masai/
    Controller/       REST controllers
    Service/          Business logic
    Repository/       Spring Data repositories
    model/            JPA entities and DTOs
    Exception/        Custom exceptions and global error handling
    config/           OpenAPI configuration
  src/main/resources/
    application.properties
    data.sql
Shop Karo Frontend/
  *.html              Frontend pages
  scripts/             Frontend API clients
  styles/              Shared stylesheets
```

## Running the API

From the repository root:

```bash
cd OnlineShoppingApp
./mvnw spring-boot:run
```

On Windows, use `mvnw.cmd spring-boot:run`.

The default development configuration uses an in-memory H2 database. The API is available at `http://localhost:8080`.

Useful development endpoints:

- Health check: `GET /healthCheck`
- Swagger UI: `http://localhost:8080/swagger-ui.html`
- OpenAPI document: `GET /v3/api-docs`
- H2 console: `http://localhost:8080/h2-console`

## API Documentation

All request and response bodies use JSON unless otherwise stated. Replace `{baseUrl}` with `http://localhost:8080`.

### Authentication

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/login` | Log in a customer or admin and receive a session object. |
| `POST` | `/logout?key={sessionKey}` | Delete the current session. |

Login request:

```json
{
  "userId": "customer-mobile-number-or-admin-email",
  "password": "your-password",
  "type": "customer"
}
```

Use `admin` for an administrator login. The returned session key is required by product, category, customer, and order mutation endpoints that accept `sessionKey` or `key`.

### Customers

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/customerSave` | Register a customer. |
| `GET` | `/customers` | List customers. |
| `GET` | `/customerGet/{id}` | Get a customer by ID. |
| `PUT` | `/customerUpdate?Session%20Key={key}` | Update a customer. |
| `DELETE` | `/customerDelete?Session%20Key={key}` | Delete a customer. The customer ID is read from the request body. |

### Products

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/products` | List all products. |
| `GET` | `/products/{id}` | Get a product by ID. |
| `POST` | `/products?sessionKey={key}` | Add a product. |
| `PUT` | `/products?sessionKey={key}` | Update a product. |
| `DELETE` | `/products/{id}?sessionKey={key}` | Delete a product. |

Product request example:

```json
{
  "productName": "Running Shoes",
  "image": "https://example.com/shoes.jpg",
  "price": 79.99,
  "description": "Lightweight running shoes",
  "manufacturer": "ShopKaro",
  "quantity": 25,
  "category": {
    "catId": 1
  }
}
```

### Categories

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/category` | List categories. |
| `GET` | `/category/name?category={category}` | List products in a category. |
| `POST` | `/category?sessionKey={key}` | Add a category. |
| `DELETE` | `/category/{id}?sessionKey={key}` | Delete a category. |

The same category read operations are also available under `/admin/category` and `/admin/category/name`.

### Admin Product Operations

The `/admin` routes mirror product and category management operations:

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/admin/products` | List products. |
| `GET` | `/admin/products/{id}` | Get a product. |
| `POST` | `/admin/products?sessionKey={key}` | Add a product. |
| `PUT` | `/admin/products?sessionKey={key}` | Update a product. |
| `DELETE` | `/admin/products/{id}?sessionKey={key}` | Delete a product. |
| `GET` | `/admin/category` | List categories. |
| `GET` | `/admin/category/name?category={category}` | List products by category. |
| `POST` | `/admin/category?sessionKey={key}` | Add a category. |
| `DELETE` | `/admin/category/{id}?sessionKey={key}` | Delete a category. |

### Cart

Cart operations identify the cart with `cartId` and the product with `productId`.

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/carts/addProduct?cartId={cartId}&productId={productId}` | Add a product. |
| `DELETE` | `/carts/deletProduct?cartId={cartId}&productId={productId}` | Remove a product. |
| `PATCH` | `/carts/updateProduct?cartId={cartId}&productId={productId}&quantity={quantity}` | Increase a product quantity. |
| `GET` | `/carts/emptyCart?cartId={cartId}` | Remove all products. |
| `GET` | `/carts/viewProducts?cartId={cartId}` | View products in a cart. |

### Orders

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/orders?customerId={customerId}` | Create an order from the customer cart. |
| `PUT` | `/orders/{key}` | Update an order. The order ID is in the request body. |
| `DELETE` | `/orders/{orderId}/{key}` | Delete an order. |
| `GET` | `/ordersId/{orderId}` | Get an order by ID. |
| `GET` | `/orders` | List all orders. |
| `GET` | `/ordersDate/{date}` | List orders by date in `YYYY-MM-DD` format. |
| `GET` | `/ordersCity/{city}` | List orders by city. |

### Addresses

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/address` | List addresses. |
| `GET` | `/address/{id}` | Get an address by ID. |

## Request Models

Customer registration uses validation annotations for names, mobile number, email, and password.

```json
{
  "firstName": "Alex",
  "lastName": "Morgan",
  "image": "https://example.com/profile.jpg",
  "mobileNumber": "9876543210",
  "email": "alex@example.com",
  "password": "secret123",
  "address": {
    "streetName": "Main Street",
    "buildingName": "12A",
    "city": "New Delhi",
    "state": "Delhi",
    "country": "India",
    "pincode": "110001"
  }
}
```

## Response and Error Handling

Successful responses return the resource or collection as JSON. The application uses a global exception handler that returns an error object containing:

```json
{
  "timeStamp": "2026-08-22T12:00:00",
  "message": "Product not found.",
  "details": "uri=/products/999"
}
```

Most application exceptions currently return `400 Bad Request`; validation and duplicate-record errors return `406 Not Acceptable`.

## Known Limitations

- The default profile uses an in-memory H2 database, so data is not persistent after restart.
- Authentication is implemented with custom database sessions rather than Spring Security and JWT.
- Passwords are currently handled by the application model and should be replaced with a password hash before production use.
- Several read endpoints and cart endpoints do not accept a session key and require stronger ownership checks before production deployment.
- H2 console and SQL logging are enabled for development only.
- The current test suite contains only a Spring context-loading test.

## ER Diagram

![ShopKaro ER diagram](https://user-images.githubusercontent.com/71522419/236664589-b3302ac1-f1bc-4010-9bdc-80f90c69b7d7.png)
