# TaskFlow — Employee Management System

TaskFlow is a modern **Employee Management System** built with **Laravel** and **Flutter**. The project provides a web-based management platform for administrators and managers, along with a dedicated Flutter mobile application for employees.

The system uses a **RESTful API with Laravel Sanctum authentication** to securely connect the Flutter application with the Laravel backend.

---
## Here you can download the apk file for the app and view screenshots of pages
https://drive.google.com/drive/folders/1qygABh5PY2p7KGcKFHI-n0goRMf17znr?usp=drive_link

## 🚀 Project Overview

TaskFlow is designed to simplify employee and task management within an organization.

The system supports three main user roles:

* **Admin** — Manage users and system-level information.
* **Manager** — Manage employees, projects, and tasks.
* **Employee** — Access assigned tasks and employee-related features through the mobile application.

The Flutter mobile application currently focuses on the **Employee** role.

---

## ✨ Features

### Web Application

* User authentication
* User registration
* Role-based access
* Admin user management
* Manager employee management
* Project management
* Task creation and management
* Task status updates
* Employee dashboard
* Manager dashboard
* Admin dashboard
* Secure session-based authentication

### Flutter Mobile Application

* Modern dark UI
* Neomorphic design
* Neon cyan theme
* Employee login
* Employee registration
* Laravel REST API integration
* Laravel Sanctum token authentication
* Employee dashboard
* Employee information display
* Task overview
* Attendance overview
* Quick action menu
* Logout functionality
* Secure API communication

---

## 🎨 UI Design

The Flutter application uses a **dark neomorphic interface** with a neon cyan accent.

### Main Theme

```text
Background:
ARGB(255, 11, 11, 18)

Card:
ARGB(255, 16, 16, 26)

Neon Accent:
ARGB(255, 0, 210, 255)
```

The interface uses:

* Soft shadows
* Rounded cards
* Neon highlights
* Glassmorphism elements
* Dark backgrounds
* Minimal modern icons
* Responsive Flutter layouts

---

## 🏗️ System Architecture

```text
                    TASKFLOW SYSTEM
                         │
          ┌──────────────┴──────────────┐
          │                             │
          ▼                             ▼
   Laravel Web App              Flutter Mobile App
          │                             │
          │                             │
          ▼                             ▼
    Laravel Backend  ◄──────────── REST API
          │
          ▼
      PostgreSQL
          │
          ▼
    Laravel Sanctum
```

The Flutter application communicates with Laravel through REST API endpoints.

---

## 🔐 Authentication

The mobile application uses **Laravel Sanctum personal access tokens**.

### Login

```http
POST /api/login
```

Request:

```json
{
    "email": "employee@example.com",
    "password": "your-password"
}
```

Successful response:

```json
{
    "message": "Login successful.",
    "token": "1|xxxxxxxxxxxxxxxx",
    "user": {
        "id": 4,
        "name": "Elliot Employee",
        "email": "employee@example.com",
        "role": "employee"
    }
}
```

The Flutter application stores the token and uses it for authenticated requests.

---

## 📝 Registration

Employees can create an account from the Flutter application.

### Endpoint

```http
POST /api/register
```

Request:

```json
{
    "name": "Test Employee",
    "email": "testemployee@example.com",
    "password": "Test@123456",
    "password_confirmation": "Test@123456"
}
```

Successful response:

```json
{
    "message": "Account created successfully.",
    "token": "6|xxxxxxxxxxxxxxxx",
    "user": {
        "name": "Test Employee",
        "email": "testemployee@example.com",
        "role": "employee",
        "id": 5
    }
}
```

New accounts created through the mobile application are automatically assigned the:

```text
employee
```

role.

---

## 🚪 Logout

The Flutter application sends the user's Sanctum token to:

```http
POST /api/logout
```

After successful logout:

1. The Laravel token is invalidated.
2. The token is removed from local Flutter storage.
3. The navigation stack is cleared.
4. The user is returned to the Sign In page.

---

## 📡 API Endpoints

| Method | Endpoint        | Authentication | Description             |
| ------ | --------------- | -------------- | ----------------------- |
| POST   | `/api/login`    | No             | Employee login          |
| POST   | `/api/register` | No             | Create employee account |
| POST   | `/api/logout`   | Yes            | Logout current user     |
| GET    | `/api/user`     | Yes            | Get authenticated user  |

Authenticated requests require:

```http
Authorization: Bearer YOUR_TOKEN
```

---

# 🛠️ Technologies Used

## Backend

* PHP
* Laravel
* Laravel Sanctum
* PostgreSQL
* Blade
* Laravel Routing
* REST API

## Frontend

* Flutter
* Dart
* Material Design
* HTTP/REST API
* Local token storage

## Development Tools

* Visual Studio Code
* Android Studio
* Postman
* Git
* GitHub
* Render

---

# 📁 Project Structure

## Laravel Backend

```text
app/
├── Http/
│   └── Controllers/
│       ├── Api/
│       │   └── AuthController.php
│       ├── AuthController.php
│       ├── AdminUserController.php
│       ├── ManagerEmployeeController.php
│       ├── ProjectController.php
│       └── TaskController.php
│
├── Models/
│   └── User.php
│
routes/
├── web.php
└── api.php

database/
├── migrations/
└── seeders/

resources/
└── views/
```

## Flutter Application

```text
lib/
├── models/
│   └── user.dart
│
├── screens/
│   ├── signin.dart
│   ├── create.dart
│   └── employee_dashboard.dart
│
├── services/
│   ├── api_service.dart
│   └── auth_service.dart
│
└── storage/
    └── token_storage.dart
```

---

# ⚙️ Installation

## 1. Clone the Repository

```bash
git clone YOUR_REPOSITORY_URL
```

Move into the project directory:

```bash
cd task-flow
```

---

# 🔧 Laravel Setup

Install PHP dependencies:

```bash
composer install
```

Create the environment file:

```bash
cp .env.example .env
```

Generate the application key:

```bash
php artisan key:generate
```

Configure the database in `.env`.

Example:

```env
DB_CONNECTION=pgsql
DB_HOST=YOUR_DATABASE_HOST
DB_PORT=5432
DB_DATABASE=YOUR_DATABASE
DB_USERNAME=YOUR_USERNAME
DB_PASSWORD=YOUR_PASSWORD
```

Run migrations:

```bash
php artisan migrate
```

Start the Laravel development server:

```bash
php artisan serve
```

The backend will normally be available at:

```text
http://127.0.0.1:8000
```

---

# 📱 Flutter Setup

Make sure Flutter is installed:

```bash
flutter doctor
```

Install Flutter dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

For Android:

```bash
flutter run
```

---

# 🔗 API Configuration

The Flutter application communicates with the Laravel backend through the API base URL.

For production, the API points to the deployed TaskFlow backend:

```text
https://task-flow-website.onrender.com/api
```

For local development, the API URL should be changed according to the environment.

For example:

```text
http://10.0.2.2:8000/api
```

when using the Android Emulator with a locally running Laravel server.

---

# 🧪 API Testing

The API can be tested using **Postman** before connecting it to Flutter.

### Login Test

```http
POST /api/login
```

Body:

```json
{
    "email": "employee@example.com",
    "password": "your-password"
}
```

### Registration Test

```http
POST /api/register
```

Body:

```json
{
    "name": "Test Employee",
    "email": "testemployee@example.com",
    "password": "Test@123456",
    "password_confirmation": "Test@123456"
}
```

### Current User

```http
GET /api/user
```

Header:

```http
Authorization: Bearer YOUR_TOKEN
```

### Logout

```http
POST /api/logout
```

Header:

```http
Authorization: Bearer YOUR_TOKEN
```

---

# 🔒 Security

The application implements several authentication and security mechanisms:

* Password hashing using Laravel's hashing system
* Laravel Sanctum API tokens
* Authenticated API routes
* Role-based access
* Protected employee endpoints
* Token deletion during logout
* Server-side request validation
* Unique email validation

Only users with the `employee` role are permitted to authenticate through the Flutter employee application.

---

# 🌐 Deployment

The Laravel backend is deployed using **Render**.

Production API:

```text
https://task-flow-website.onrender.com/api
```

The Flutter application communicates with the deployed Laravel API for authentication and employee services.

---

# 🔄 Application Flow

### Employee Login

```text
Open Flutter App
       ↓
Sign In
       ↓
Enter Email & Password
       ↓
POST /api/login
       ↓
Laravel Authentication
       ↓
Sanctum Token Generated
       ↓
Token Stored Locally
       ↓
Employee Dashboard
```

### Employee Registration

```text
Create Account
       ↓
Enter Employee Information
       ↓
POST /api/register
       ↓
Laravel Creates Employee
       ↓
Sanctum Token Generated
       ↓
Token Stored
       ↓
Employee Dashboard
```

### Employee Logout

```text
Employee Dashboard
       ↓
Tap Logout
       ↓
Confirmation Dialog
       ↓
POST /api/logout
       ↓
Delete Local Token
       ↓
Clear Navigation Stack
       ↓
Sign In Page
```

---

# 🚧 Current Development Status

### Completed

* [x] Laravel web application
* [x] User authentication
* [x] Admin role
* [x] Manager role
* [x] Employee role
* [x] Project management
* [x] Task management
* [x] Laravel REST API
* [x] Laravel Sanctum authentication
* [x] API login
* [x] API registration
* [x] API logout
* [x] Flutter project setup
* [x] Flutter login interface
* [x] Flutter registration interface
* [x] Flutter API authentication
* [x] Employee dashboard
* [x] Token storage
* [x] Employee logout
* [x] Dark neomorphic UI
* [x] Neon cyan theme

### Planned Features

* [ ] Real-time employee task data
* [ ] Employee task management
* [ ] Task details
* [ ] Task status updates
* [ ] Attendance system
* [ ] Leave request system
* [ ] Employee profile
* [ ] Profile picture/avatar
* [ ] Push notifications
* [ ] Dashboard statistics from the database
* [ ] Improved API error handling
* [ ] Production mobile release

---

# 👨‍💻 Development

This project is being developed as an employee management solution combining a Laravel web platform with a Flutter mobile application.

The architecture is designed so that additional mobile features can be added through Laravel REST API endpoints without changing the existing web application.

---

# 📄 License

This project is developed for educational and project development purposes.

---

# ⭐ Acknowledgements

Built using:

* Laravel
* Flutter
* Dart
* PostgreSQL
* Laravel Sanctum
* Render
* Postman
* GitHub