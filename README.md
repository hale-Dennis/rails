

-----

# Rails Backend Concepts Blueprint

This project is a professional-grade, RESTful e-commerce backend API built with Ruby on Rails. It was developed as a comprehensive learning project to cover the entire lifecycle of a Rails application, from initial setup to advanced features.

## Core Architecture & Concepts

This application is built following standard Rails conventions and best practices, demonstrating a full range of features necessary for a modern, production-ready API.

-----

### **Phase 1-4: Core Construction (MVC & RESTful API)**

* **MVC Architecture**: The application is built on the Model-View-Controller pattern.
    * **Models**: `Product`, `User`, `Category`, `Review`. Data logic and associations are managed via **Active Record**.
    * **Controllers**: Handle API requests, orchestrate business logic, and render JSON responses.
    * **Views**: JSON output is managed by **Serializers** (similar to DTOs).
* **RESTful Routing**: Routes are defined in `config/routes.rb` using `resources` to create conventional CRUD endpoints.
* **API Versioning**: All endpoints are namespaced under `/api/v1/` to ensure maintainability and allow for future API versions without breaking client integrations.

-----

### **Phase 5: Security System (Authentication & Authorization)**

* **Authentication**: User registration and login are handled via a custom `UsersController` and `SessionsController`. Passwords are encrypted using `has_secure_password` (BCrypt).
* **Authorization**: API endpoints are protected using stateless **JSON Web Tokens (JWT)**. The token must be passed in the `Authorization: Bearer <token>` header for all protected requests. The logic is centralized in `ApplicationController`.

-----

### **Phase 6: Quality Inspection (Testing)**

* **Framework**: The application is tested using **RSpec**.
* **Model Specs**: Unit tests in `spec/models/` verify model-level validations and logic.
* **Test Database**: A separate test database is configured in `config/database.yml` and managed via `rails db:test:prepare`.

-----

### **Phase 7: Utilities (Background Jobs)**

* **Framework**: Long-running tasks are handled by **Active Job** with **Sidekiq** as the backend, using Redis for queuing.
* **Example**: When a new user registers, a `WelcomeEmailJob` is enqueued to send a welcome email asynchronously, ensuring a fast API response.

-----

### **Phase 8: Fortification (Security)**

The application is protected against common vulnerabilities by leveraging Rails' built-in security features:

* **SQL Injection**: Prevented by Active Record's automatic parameterization of query inputs.
* **Mass Assignment**: Prevented by the use of **Strong Parameters** (`require` and `permit`) in all controllers.
* **CSRF**: Handled for an API context using `protect_from_forgery with: :null_session` in the `ApplicationController`.

-----

### **Phase 9: Efficiency (Performance)**

* **N+1 Query Prevention**: Eager loading is used via `.includes()` to prevent inefficient database queries when dealing with associations.

-----

## Advanced Features Implemented

### **Deeper Data Layer**

* **Active Record Scopes**: Models contain reusable, chainable query logic (e.g., `Product.available`).
* **Model Callbacks**: `before_save` callbacks are used for data normalization (e.g., downcasing user emails).
* **Polymorphic Associations**: The `Review` model is polymorphic, allowing it to be associated with multiple other models (like `Product`).

### **Ruby Metaprogramming**

* The `Product` model dynamically generates status scopes from a constant array, demonstrating how to write DRY, metaprogrammed code.

### **Rack Middleware**

* A custom middleware `RequestLogger` (in `lib/middleware/`) is used to add a unique `X-Request-Id` header to every API response for improved traceability.

### **Rails Ecosystem Features**

* **Active Storage**: Used for handling file uploads. Products can have a `main_image` attached, which is stored locally or on a cloud service.
* **Action Mailer**: `UserMailer` is configured to send multipart (HTML and text) welcome emails to new users.
* **Action Cable (WebSockets)**: A real-time `ProductsChannel` broadcasts a message to all connected clients whenever a new product is created.

-----

## Getting Started

### **Prerequisites**

* Ruby
* Rails
* PostgreSQL
* Redis (for background jobs)

### **Setup & Installation**

1.  Clone the repository.
2.  Install dependencies: `bundle install`
3.  Configure your database credentials in `config/database.yml`.
4.  Create and migrate the database: `rails db:create db:migrate`
5.  Prepare the test database: `rails db:test:prepare`

### **Running the Application**

1.  **Start the Redis server.**
2.  **In Terminal 1**, start the Sidekiq worker: `bundle exec sidekiq`
3.  **In Terminal 2**, start the Rails server: `rails s`
4.  The API will be available at `http://localhost:3000`.

### **Running Tests**

```bash
# Run all tests
rspec

# Run a specific file
rspec spec/models/product_spec.rb
```