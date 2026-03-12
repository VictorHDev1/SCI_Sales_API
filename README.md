
# SCI Sales API


Backend REST API built with .NET 8 using Clean Architecture, Dapper, SQL Server Stored Procedures, and ASP.NET Core Web API.
This project was developed as part of a backend technical assessment to demonstrate:

- Backend architecture desig
- Database interaction using Stored Procedures
- API development with ASP.NET Core
- Micro ORM usage (Dapper)
- Integration with an external public API
- Proper error handling using Exception Middleware
- Clean and maintainable project structure

# Project Overview

The API provides a Product Management System with full CRUD operations.
All database interactions are performed using SQL Server Stored Procedures.
Additionally, the API integrates with the GitHub Public API to retrieve user information.

Main capabilities:

- Create Products
- Update Products
- Delete Products
- Get Product by Id
- List all Products
- Retrieve GitHub user information

# Technologies Used

- .NET 8
- ASP.NET Core Web API
- Dapper (Micro ORM)
- SQL Server
- Stored Procedures
- Clean Architecture
- Swagger / OpenAPI
- HttpClientFactory

# Architecture

```
├── SCI_Sales_API/
│   │   ├──Controllers/
│   │   │	├── GitHubController.cs
│   │   │	└── ProductsController.cs
│   │   └──Middleware/
│   │   	└── ExceptionHandlingMiddleware.cs
│   ├──	appsettings.json
│   ├── Program.cs
│   │    
├── SCI_Sales_Application/
│   │   ├──DTOs/
│   │   │   ├── CreateProductRequest.cs
│   │   │   └── ProductsController.cs
│   │   └──Services/
│   │       └──ProductService.cs
│   │
├──SCI_Sales_Domain/
│   │   ├──Entities/
│   │   │   └── Entities.cs
│   │   └──Interfaces/
│   │       └──IProductRepository.cs
│   │
├── SCI_Sales_Infrastructure/
│      ├──ExternalServices/
│      │   └── GitHubService.cs
│      └──Repositories/
│          └──ProductRepository.cs
│   
│
└── README.md
```

# Layer Responsibilities

Domain

Contains the core business entities and repository contracts.

Examples:
- Product entity
- Repository interfaces

Example file location:

src/SCI_Sales_Domain/Entities/Product.cs

# Application

Contains application logic and use cases.

Includes:

- DTOs
- Application Services
- Interfaces for external services

Example:

src/SCI_Sales_Application/Services/ProductService.cs

# Infrastructure

Contains implementations for:

- Database access
- Dapper repositories
- External API integrations

Example:

src/SCI_Sales_Infrastructure/Repositories/ProductRepository.cs

# API (Presentation Layer)

Responsible for:

- HTTP endpoints
- Controllers
- Middleware
- Swagger configuration

Example:

src/SCI_Sales_API/Controllers/ProductsController.cs

# Database

The database is SQL Server.

All operations are executed through Stored Procedures.

The script included creates:

- Database
- Products table
- CRUD Stored Procedures
- tigger update, delete, insert 

Location:

DataBase/1.Create_DB_SP.sql
DataBase/2.Triggers_Script.sql

Stored Procedures included:

- sp_CreateProduct
- sp_GetProductById
- sp_GetProducts
- sp_UpdateProduct
- sp_DeleteProduct

Triggers  included:
- TR_Products_Insert
- TR_Products_Update
- TR_Products_Delete

# External API Integration

The application integrates with the GitHub public API to retrieve user information.

Endpoint used internally:

https://api.github.com/users/{username}

Example API endpoint exposed by this project:

GET /api/github/{username}

Example request:

GET /api/github/octocat

Example response:
```json
{
  "login": "octocat",
  "id": 583231,
  "public_repos": 8,
  "followers": 16000
}
```
Exception Handling

The API includes a global Exception Middleware that captures unhandled exceptions and returns a standardized response.

Example error response:
```json
{
  "traceId": "00-12345",
  "message": "Price must be greater than zero",
  "statusCode": 400
}
```
# API Endpoints
Product Endpoints

Create Product

POST /api/products

Example Request
```json
{
  "name": "Laptop",
  "description": "Gaming Laptop",
  "price": 1200
}
```

Response
```json
{
  "id": 1
}
```
Get All Products

GET /api/products

Get Product by Id

GET /api/products/{id}

Example

GET /api/products/1

Update Product

PUT /api/products/{id}

Example Request
```json
{
  "name": "Laptop Updated",
  "description": "Updated description",
  "price": 1400
}
```
Delete Product

DELETE /api/products/{id}

# Prerequisites

Before running the project ensure you have installed:

- .NET 8 SDK
- SQL Server
- Git

# Setup Instructions
1 Clone the repository
git clone https://github.com/username/SCI_Sales_API.git

Navigate to the project folder:

cd SCI_Sales_API

2 Create the database

Execute the SQL script located in:

DataBase/1.Create_DB_SP.sql
DataBase/2.Triggers_Script.sql

This will create:

Database

- Products table
- Stored Procedures
- Products_Audit table
- Triggers

3 Configure Connection String

Edit:

src/SCI_Sales_API/appsettings.json

Example configuration:
```
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=SCI_Sales_DB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```
4 Run the API

From the API project folder run:

dotnet run

Or using Visual Studio:

Start Debugging (F5)

# Testing the API

Once the application starts, open Swagger:

https://localhost:5001/swagger

Swagger provides an interactive interface to test all endpoints.

Example tests:
```
POST /api/products
GET /api/products
GET /api/products/{id}
DELETE /api/products/{id}
GET /api/github/octocat

```
