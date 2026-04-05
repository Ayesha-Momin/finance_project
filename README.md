# FinanceHub - Finance Dashboard Application

A full-stack finance dashboard with role-based access control, built with **Spring Boot**, **JSP**, and **H2 Database**.

## Tech Stack
- **Backend**: Java 17, Spring Boot 3.2.5, Spring Security, Spring Data JPA
- **Frontend**: JSP + JSTL, Chart.js
- **Database**: H2 (embedded, file-based)
- **Build**: Maven

## Quick Start

### Prerequisites
- Java 17+ (`java -version`)
- Maven 3.8+ (`mvn -version`)

### Run the Application
```bash
# Clone and navigate to the project
cd demo1

# Build and run
mvn spring-boot:run
```

The application will be available at: **http://localhost:8080**

### Default Login Credentials

| Username  | Password    | Role    | Permissions                          |
|-----------|-------------|---------|--------------------------------------|
| `admin`   | `admin123`  | ADMIN   | Full access (users + records + dashboard) |
| `analyst` | `analyst123`| ANALYST | View + create/edit financial records |
| `viewer`  | `viewer123` | VIEWER  | Read-only dashboard and records      |

## Features

### Dashboard
- Total income, expenses, and net balance summary cards
- Monthly income vs expense bar chart
- Expense breakdown doughnut chart
- Category-wise income and expense lists

### Financial Records
- Full CRUD for income and expense records
- Filter by type (Income/Expense) and category
- Role-based access (Analyst can create/edit, Admin can delete)

### User Management (Admin Only)
- Create, edit, and manage user accounts
- Assign roles (Admin, Analyst, Viewer)
- Activate/deactivate user accounts

### Security
- Spring Security with form-based authentication
- Role-based access control (RBAC)
- CSRF protection
- Session management with 30-minute timeout

## Project Structure
```
src/main/java/com/finance/dashboard/
├── config/          # Security & user details service
├── controller/      # MVC controllers (Auth, Dashboard, Records, Users)
├── dto/             # Data transfer objects (DashboardSummary, etc.)
├── model/           # JPA entities (User, Role, FinancialRecord)
├── repository/      # Spring Data JPA repositories
├── service/         # Business logic layer
└── FinanceDashboardApplication.java

src/main/resources/
├── application.properties
├── schema.sql       # Database schema
└── data.sql         # Seed data

src/main/webapp/
├── css/style.css    # Design system
└── WEB-INF/views/   # JSP pages
    ├── includes/sidebar.jsp
    ├── login.jsp
    ├── dashboard.jsp
    ├── records.jsp
    ├── record-form.jsp
    ├── users.jsp
    ├── user-form.jsp
    └── access-denied.jsp
```

## H2 Database Console
Access the built-in database console at: **http://localhost:8080/h2-console**
- JDBC URL: `jdbc:h2:file:./data/financedb`
- Username: `sa`
- Password: (leave empty)

## API Endpoints

| Method | Path                  | Access          | Description              |
|--------|-----------------------|-----------------|--------------------------|
| GET    | `/login`              | Public          | Login page               |
| GET    | `/dashboard`          | All roles       | Dashboard analytics      |
| GET    | `/records`            | All roles       | List financial records   |
| GET    | `/records/new`        | Analyst, Admin  | New record form          |
| POST   | `/records/new`        | Analyst, Admin  | Create record            |
| GET    | `/records/edit/{id}`  | Analyst, Admin  | Edit record form         |
| POST   | `/records/edit/{id}`  | Analyst, Admin  | Update record            |
| POST   | `/records/delete/{id}`| Admin           | Delete record            |
| GET    | `/users`              | Admin           | List users               |
| GET    | `/users/new`          | Admin           | New user form            |
| POST   | `/users/new`          | Admin           | Create user              |
| GET    | `/users/edit/{id}`    | Admin           | Edit user form           |
| POST   | `/users/edit/{id}`    | Admin           | Update user              |
| POST   | `/users/toggle/{id}`  | Admin           | Toggle user active state |
