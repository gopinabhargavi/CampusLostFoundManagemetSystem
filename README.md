# Campus Lost & Found Management System

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Servlet-007396?style=for-the-badge&logo=eclipse&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)

> A centralized, role-based web application for reporting, discovering, managing, and resolving lost and found items across a campus community.

**Repository:** [gopinabhargavi/CampusLostFoundManagemetSystem](https://github.com/gopinabhargavi/CampusLostFoundManagemetSystem)

---

## Table of Contents

- [Project Overview](#-project-overview)
- [System Architecture](#-system-architecture)
- [Development Methodology](#-development-methodology)
- [Features Breakdown](#-features-breakdown)
- [Tech Stack](#-tech-stack)
- [Database Design](#-database-design)
- [Folder Structure](#-folder-structure)
- [Application Workflow](#-application-workflow)
- [Engineering Decisions](#-engineering-decisions)
- [Testing and Validation](#-testing-and-validation)
- [Getting Started](#-getting-started)
- [Configuration](#-configuration)
- [Security Considerations](#-security-considerations)
- [Achievements](#-achievements)
- [Future Enhancements](#-future-enhancements)
- [Contributing](#-contributing)
- [License](#-license)

---

## 📌 Project Overview

### Problem Statement

Universities and colleges often manage lost and found records through disconnected methods such as notice boards, WhatsApp groups, verbal announcements, or standalone registers. These approaches make it difficult to:

- Search for a previously reported item quickly
- Verify whether an item belongs to a genuine owner
- Organize lost and found records by category or location
- Track item status from **available** to **claimed**
- Provide administrators with control over users and reports
- Prevent duplicate or unstructured information

### Why This Project Was Built

The Campus Lost & Found Management System provides a structured digital workflow for item recovery. It brings students, campus administrators, categories, and item records into one system with role-specific capabilities.

The project demonstrates practical full-stack Java development using:

- Java Servlets for request processing
- JSP pages for server-rendered UI
- JDBC and the DAO pattern for database operations
- MySQL for persistent storage
- HTTP sessions for authentication and role-based access

### Real-World Impact

- Reduces the time required to report and locate a lost item
- Creates a searchable institutional record instead of scattered messages
- Gives administrators a centralized view of students and reports
- Makes item ownership and status easier to track
- Supports a transparent, auditable campus-wide process
- Provides a foundation for broader campus service digitization

### Target Users

| Actor | Primary Responsibility |
|---|---|
| Student | Register, log in, report lost/found items, search records, edit personal reports, and view report history |
| Administrator | Manage students, categories, items, statuses, and overall system operations |
| Campus Staff / Security | Future integration candidate for claim verification and physical item handover |

### Core Objectives

1. Centralize lost and found information.
2. Separate student and administrator responsibilities.
3. Standardize item entries using categories and locations.
4. Support CRUD operations for users, categories, and item reports.
5. Track each item as `AVAILABLE` or `CLAIMED`.
6. Use server-side sessions and role checks to protect dashboard workflows.
7. Apply the DAO pattern to isolate SQL operations from presentation logic.

### Business Value

- **Operational efficiency:** Replaces manual tracking with a searchable database.
- **Data consistency:** Categories, item types, locations, and statuses follow structured fields.
- **Accountability:** Reports are associated with registered users.
- **Administrative control:** Sensitive operations are available to administrators.
- **Scalability potential:** The modular structure can evolve into a REST API, mobile client, notification service, or claim workflow.

---

## 🏗 System Architecture

### High-Level Architecture

```mermaid
flowchart LR
    Student[Student Browser] -->|HTTP Request| JSP[JSP Presentation Layer]
    Admin[Admin Browser] -->|HTTP Request| JSP

    JSP --> Servlet[Java Servlet Controllers]
    Servlet --> Session[HTTP Session and Role Context]
    Servlet --> DAO[DAO and Transaction Layer]

    DAO --> JDBC[JDBC Driver]
    JDBC --> MySQL[(MySQL Database)]

    subgraph Application Server
        JSP
        Servlet
        Session
        DAO
    end
```

### Architecture Layers

| Layer | Responsibility | Key Implementations |
|---|---|---|
| Presentation | Render dashboards, forms, tables, and feedback | JSP pages (`index.jsp`, `login.jsp`, `student.jsp`, `admin.jsp`, and others) |
| Controller | Handle HTTP requests, validate input, create sessions, redirect users | Java Servlets such as `LoginServlet`, `SaveItem`, `SearchItem`, and dashboard servlets |
| Business / Data Access | Encapsulate database operations and entity transformation | `UserDAO`, `ItemDAO`, `CategoryDAO` |
| Domain Model | Represent application entities | `User`, `Item`, `Category` |
| Database | Persist users, categories, and item reports | JDBC-connected MySQL database |

### Module Interactions

1. A user submits a JSP form.
2. A servlet receives request parameters.
3. The servlet performs basic validation and invokes a model or DAO method.
4. The DAO builds a parameterized SQL query through JDBC.
5. MySQL executes the operation and returns a result set or affected-row count.
6. The DAO maps data into Java objects.
7. The servlet forwards or redirects the request to an appropriate JSP page.

### Role Model

```mermaid
flowchart TD
    Login[Login] --> Validate[Validate Email and Password]
    Validate --> Role{User Role}
    Role -->|STUDENT| StudentDashboard[Student Dashboard]
    Role -->|ADMIN| AdminDashboard[Admin Dashboard]

    StudentDashboard --> Report[Report Lost / Found Item]
    StudentDashboard --> Search[Search Items]
    StudentDashboard --> OwnReports[View or Edit Own Reports]

    AdminDashboard --> ManageUsers[Manage Students]
    AdminDashboard --> ManageCategories[Manage Categories]
    AdminDashboard --> ManageItems[Manage All Items]
    AdminDashboard --> UpdateStatus[Update Item Status]
```

---

## ⚙️ Development Methodology

### Agile Approach

The project follows an incremental and iterative Agile-style development approach. Work is divided into focused feature slices so that the system can evolve from authentication to item management and then to complete administrative control.

### Sprint Breakdown

| Sprint | Goal | Outcome |
|---|---|---|
| Sprint 1 | Project setup and database foundation | Eclipse project structure, MySQL connection, core entities |
| Sprint 2 | Authentication | Registration, login, sessions, role detection |
| Sprint 3 | Student workflows | Student dashboard and personal report management |
| Sprint 4 | Item workflows | Create, edit, search, and delete lost/found item reports |
| Sprint 5 | Administrative workflows | Student, category, item, and status management |
| Sprint 6 | Validation and hardening | Input validation, status enforcement, transaction handling, UI improvements |

### Iterative Delivery Cycle

```mermaid
flowchart LR
    Plan[Requirement Analysis] --> Design[Model and UI Design]
    Design --> Build[Feature Implementation]
    Build --> Test[Manual Testing]
    Test --> Review[Review and Feedback]
    Review --> Improve[Refinement]
    Improve --> Next[Next Sprint]
```

### Challenges and Improvements

- **Challenge:** Keeping SQL separate from UI logic  
  **Response:** Introduced DAO classes and model objects.

- **Challenge:** Different permissions for students and administrators  
  **Response:** Added role values and role-based dashboard redirection.

- **Challenge:** Preventing unintended item updates or deletions  
  **Response:** Applied user-ID conditions to student operations.

- **Challenge:** Maintaining data integrity during writes  
  **Response:** Used JDBC transactions with commit and rollback handling for relevant operations.

- **Challenge:** Supporting search and filtering consistently  
  **Response:** Centralized database queries in `ItemDAO`.

- **Challenge:** Avoiding direct SQL string concatenation  
  **Response:** Used `PreparedStatement` parameter binding across DAO operations.

---

## ✨ Features Breakdown

### Authentication and Account Management

- Student registration
- Student login
- Default administrator account support
- Server-side `HttpSession` creation
- Role stored in the session
- Automatic redirection to the student or administrator dashboard
- Logout support

**Implementation:** `RegisterServlet`, `LoginServlet`, `Logout`, `UserDAO`, `User`, and `login.jsp` / `register.jsp`.

### Student Dashboard

- View available and reported items
- Navigate to item submission
- View personal reports
- Search and filter records
- Access profile and account actions

**Implementation:** `StudentDashboard.java`, `student.jsp`, `myreports.jsp`, `search.jsp`.

### Lost and Found Item Reporting

Each item report can include:

- Item name
- Lost or found classification
- Category
- Location
- Description
- Image path
- Availability or claimed status
- Associated reporter ID

**Implementation:** `SaveItem.java`, `Item.java`, `ItemDAO`, and `additem.jsp`.

### Item Search and Discovery

- Search by category
- Search by item ID
- Retrieve all items
- Filter records by lost or found type
- View user and category details for a selected item

**Implementation:** `SearchItem.java`, `GetAllItems.java`, `search.jsp`, and `viewitems.jsp`.

### Personal Report Management

- Students can view only their own reports
- Student-side edit operations are restricted by both item ID and user ID
- Student-side deletion operations are restricted by both item ID and user ID

**Implementation:** `EditItem.java`, `DeleteItem.java`, `UpdateItemStatus.java`, and `ItemDAO`.

### Administrator Dashboard

- View system items
- Update item status
- Edit or delete item reports
- Manage categories
- Manage student accounts
- Create an administrator account

**Implementation:** `AdminDashboard.java`, `admin.jsp`, `ManageCategory.java`, `ManageStudent.java`, `CreateAdmin.java`.

### Category Management

- Add categories
- Edit category name and description
- Delete categories
- Select categories while reporting items

**Implementation:** `Category.java`, `CategoryDAO`, and `categories.jsp`.

### Student Management

- View all registered students
- Edit student details
- Delete a student only when no item reports are associated

**Implementation:** `ManageStudent.java`, `UserDAO`, `students.jsp`, `editstudent.jsp`.

### Item Status Tracking

Items support two explicit states:

- `AVAILABLE`: The item remains in the lost/found process
- `CLAIMED`: The item has been resolved and claimed

Status updates are restricted to these accepted values.

**Implementation:** `UpdateItemStatus.java` and `ItemDAO.updateItemStatus()`.

---

## 🛠 Tech Stack

### Frontend

- JavaServer Pages (JSP)
- HTML5
- CSS3
- JavaScript
- Server-side JSP rendering

### Backend

- Java
- Java Servlets
- JDBC
- DAO pattern
- HTTP session management
- Eclipse Dynamic Web Project configuration

### Database

- MySQL
- MySQL Connector/J
- Prepared SQL statements
- Foreign-key-oriented entity relationships
- JDBC transaction handling

### Authentication

- Email and password login
- Java HTTP sessions
- Role-based routing for `STUDENT` and `ADMIN`

> The current implementation stores credentials directly in the database. For production use, passwords should be hashed using a proven password-hashing library.

### AI/ML Integration

The repository does **not** currently contain AI/ML models or external AI services. The architecture can be extended with:

- Image similarity search
- Text-based item matching
- Smart category recommendations
- Duplicate report detection
- Fraud or abuse detection

### Deployment / Runtime

- Java Servlet container such as Apache Tomcat
- Eclipse IDE
- MySQL Server
- JDBC/MySQL Connector
- Optional GitHub Actions for future CI/CD

---

## 🗄 Database Design

The application uses a relational model centered on users, categories, and items.

```mermaid
erDiagram
    USERS ||--o{ ITEMS : reports
    CATEGORIES ||--o{ ITEMS : classifies

    USERS {
        int user_id PK
        varchar name
        varchar email
        varchar phone
        varchar password
        varchar role
    }

    CATEGORIES {
        int category_id PK
        varchar category_name
        varchar description
    }

    ITEMS {
        int item_id PK
        int user_id FK
        int category_id FK
        varchar item_name
        varchar item_type
        varchar location
        varchar description
        varchar image_path
        varchar status
    }
```

### Entity Relationships

- One student can report multiple items.
- One category can classify multiple items.
- One item belongs to one reporter and one category.
- A student cannot be deleted while they still have item reports.
- Item status is constrained to `AVAILABLE` or `CLAIMED` in the application logic.

> Database schema scripts are not currently included in the repository. Administrators should create the `campus_lost_found` database and matching tables before running the application.

---

## 📂 Folder Structure

The repository uses a compact Eclipse-oriented layout with source and JSP files visible at the project root.

```text
CampusLostFoundManagemetSystem/
├── .classpath                 # Eclipse Java classpath configuration
├── .project                   # Eclipse project metadata
├── LICENSE                    # MIT license
├── README.md                  # Project documentation
├── *.java                     # Servlet, DAO, model, and utility classes
└── *.jsp                      # Presentation and dashboard pages
```

### Major Java Files

| File / Group | Purpose |
|---|---|
| `LoginServlet.java` | Authentication and role-based navigation |
| `RegisterServlet.java` | Student registration |
| `Logout.java` | Session termination |
| `StudentDashboard.java` | Student dashboard entry point |
| `AdminDashboard.java` | Administrator dashboard entry point |
| `SaveItem.java` | Lost/found item submission |
| `GetAllItems.java` | Retrieve item records |
| `SearchItem.java` | Item lookup and search workflows |
| `EditItem.java` | Edit item records |
| `DeleteItem.java` | Delete item records |
| `UpdateItemStatus.java` | Change item status |
| `ManageStudent.java` | Student administration |
| `ManageCategory.java` | Category administration |
| `CreateAdmin.java` | Administrator setup |
| `ConnectionManager.java` | JDBC connection creation |
| `UserDAO.java` | User persistence operations |
| `ItemDAO.java` | Item persistence operations |
| `CategoryDAO.java` | Category persistence operations |
| `User.java`, `Item.java`, `Category.java` | Domain model classes |

### Major JSP Pages

| Page | Purpose |
|---|---|
| `index.jsp` | Public landing page |
| `login.jsp` | User login form |
| `register.jsp` | Student registration form |
| `student.jsp` | Student dashboard |
| `admin.jsp` | Administrator dashboard |
| `additem.jsp` | Report a lost/found item |
| `viewitems.jsp` | View and manage item records |
| `search.jsp` | Search interface |
| `myreports.jsp` | Student report history |
| `categories.jsp` | Category management |
| `students.jsp` | Student management |
| `edititem.jsp` | Item editing |
| `editstudent.jsp` | Student editing |

---

## 🔄 Application Workflow

### Authentication Flow

```mermaid
sequenceDiagram
    actor Student as Student / Admin
    participant JSP as Login JSP
    participant Servlet as Login Servlet
    participant DAO as UserDAO
    participant DB as MySQL

    Student->>JSP: Enter email and password
    JSP->>Servlet: POST /login
    Servlet->>DAO: loginUser(email, password)
    DAO->>DB: PreparedStatement query
    DB-->>DAO: Matching user or null
    DAO-->>Servlet: User object

    alt ADMIN
        Servlet-->>Student: Redirect to /adminDashboard
    else STUDENT
        Servlet-->>Student: Redirect to /studentDashboard
    else Invalid credentials
        Servlet-->>JSP: Return validation error
    end
```

### Student Item-Reporting Flow

1. Student logs in.
2. The system redirects to the student dashboard.
3. The student opens the add-item page.
4. The student provides item type, name, category, location, description, and image path.
5. The servlet validates required fields.
6. `ItemDAO.saveItem()` inserts a record with status `AVAILABLE`.
7. The transaction is committed.
8. The item appears in the item list and under the reporting student's reports.

### Search Flow

1. A user selects or enters a search/filter value.
2. The search request reaches `SearchItem` or a category-based item method.
3. `ItemDAO` executes a parameterized query.
4. The result set is mapped into `Item` objects.
5. JSP renders the matching records.

### Administrator Workflow

1. Administrator logs in.
2. The system creates an authenticated session and routes to `admin.jsp`.
3. The administrator may:
   - View all items
   - Edit item details
   - Delete invalid or duplicate reports
   - Change status to `AVAILABLE` or `CLAIMED`
   - Add, edit, or remove categories
   - View, edit, or delete students

### Status Workflow

```mermaid
stateDiagram-v2
    [*] --> AVAILABLE: Item reported
    AVAILABLE --> CLAIMED: Ownership verified and item returned
    CLAIMED --> [*]
```

---

## 📊 Engineering Decisions

### Why Java Servlets and JSP

- Mature, well-supported server-side technologies
- Clear separation of request handling and rendering
- Suitable for academic and enterprise-style web applications
- Direct integration with JDBC and MySQL
- Demonstrates servlet lifecycle and HTTP session concepts

### Why the DAO Pattern

- Keeps SQL operations out of JSP pages
- Provides reusable CRUD methods
- Centralizes database behavior
- Makes the UI and database layers easier to maintain independently

### Why JDBC and MySQL

- Direct, transparent relational database access
- Strong fit for structured entities and joins
- No additional ORM abstraction is required for this project size
- Prepared statements reduce SQL injection risk
- Transactions support atomic write operations

### Performance Considerations

- Read operations use `setAutoCommit(true)` where appropriate.
- Relevant writes use prepared statements and transaction commit/rollback behavior.
- Lists and detail pages retrieve only required fields for their query context.
- SQL filters execute at the database layer rather than filtering large collections in Java.
- Item and category joins reduce the need for unnecessary follow-up lookups.

### Scalability Considerations

For a larger deployment, the project can evolve through:

- Database connection pooling
- Schema indexing on email, item type, category, and status
- Paginated item lists
- Cached category lookups
- REST API extraction
- Separation of frontend and backend
- Object-relational mapping
- Containerized deployment
- Horizontal application-server scaling

---

## 🧪 Testing and Validation

### Validation Coverage

- Required login fields are checked before authentication.
- Only `ADMIN` and `STUDENT` roles are accepted during login.
- Item status updates reject values other than `AVAILABLE` or `CLAIMED`.
- Student item edits and deletions are scoped to the logged-in student ID.
- Student deletion is blocked when associated item reports exist.
- DAO operations verify database connection availability where implemented.

### Recommended Manual Test Matrix

| Area | Test Case | Expected Result |
|---|---|---|
| Registration | Valid new student | Account created with STUDENT role |
| Registration | Duplicate email | Account is not created; error shown |
| Login | Valid student | Redirect to student dashboard |
| Login | Valid admin | Redirect to admin dashboard |
| Login | Invalid credentials | Login remains on login page with error |
| Item report | Complete valid report | Item saved as AVAILABLE |
| Item report | Missing required field | Submission rejected |
| Search | Existing item ID/category | Matching item is displayed |
| Search | Unknown item | Empty or appropriate no-result state |
| Status | Set to CLAIMED | Status persists and list reflects update |
| Student | Delete student with reports | Deletion is prevented |
| Admin | Edit category | Category update is persisted |

### Responsiveness and Browser Checks

UI behavior should be tested across common desktop and mobile viewport sizes. Before release, validate the JSP pages in:

- Google Chrome
- Mozilla Firefox
- Microsoft Edge
- Safari, where available

### Performance Checks

- Verify database availability and slow-query logs
- Test item-list rendering with sample bulk records
- Confirm transaction rollback on failed writes
- Validate page load behavior under concurrent users
- Review JSP and server logs for repeated exceptions

---

## 🚀 Getting Started

### Prerequisites

- JDK 8 or a compatible Java version
- Apache Tomcat or another compatible Servlet/JSP container
- MySQL Server
- MySQL Connector/J
- Eclipse IDE for Java EE / Enterprise Java Developers

### 1. Clone the Repository

```bash
git clone https://github.com/gopinabhargavi/CampusLostFoundManagemetSystem.git
cd CampusLostFoundManagemetSystem
```

### 2. Import into Eclipse

1. Open Eclipse.
2. Select **File → Import → Existing Projects into Workspace** or import it as a Dynamic Web Project if required.
3. Configure the project to use a Java Runtime and a server runtime.
4. Add MySQL Connector/J to the project or server classpath.

### 3. Create the MySQL Database

```sql
CREATE DATABASE campus_lost_found;
USE campus_lost_found;
```

Create tables for `users`, `categories`, and `items`, following the entity relationships documented above.

### 4. Configure the JDBC Connection

Update `ConnectionManager.java` with the environment-specific values:

```java
String driver = "com.mysql.cj.jdbc.Driver";
String url = "jdbc:mysql://localhost:3306/campus_lost_found";
String username = "root";
String password = "your_mysql_password";
```

### 5. Deploy and Run

1. Add the project to the configured Tomcat server.
2. Start MySQL.
3. Start Tomcat.
4. Open:

```text
http://localhost:8080/CampusLostFoundManagemetSystem/
```

The exact context path depends on Eclipse/Tomcat project configuration.

---

## 🔐 Security Considerations

The repository includes several good baseline practices and several areas recommended for production hardening:

- Use of `PreparedStatement` for parameter binding
- Role validation during login
- Ownership checks for student update/delete operations
- Session-based role and user state
- Explicit status validation

Recommended improvements:

- Hash passwords using BCrypt or a similar maintained password-hashing algorithm
- Move database credentials to environment variables or a secrets manager
- Add server-side role checks on every protected servlet
- Add CSRF protection
- Implement secure session configuration
- Validate and sanitize file/image paths
- Introduce database constraints and referential integrity
- Add centralized authentication filters
- Configure audit logging
- Apply HTTPS in production
- Define account lockout and password-reset workflows

---

## 🏆 Achievements

- Implemented a complete student-to-administrator lost-and-found workflow
- Designed and integrated Java, JDBC, JSP, Servlet, and MySQL layers
- Built role-based dashboards for students and administrators
- Implemented DAO-based CRUD operations
- Added item status lifecycle tracking
- Applied ownership restrictions to student operations
- Added transaction and status validation logic
- Created a modular Eclipse project suitable for continued enhancement

> Hackathon rankings, awards, certifications, or team-contribution details should be added here when available. They were not present in the repository metadata or source at the time of this README update.

---

## 🔮 Future Enhancements

### Product Features

- OTP or two-factor authentication
- Password reset and email verification
- Image upload with cloud/object storage
- Claim request and approval workflow
- Automated email or SMS notifications
- Lost item and found item matching
- AI-assisted category and item-description suggestions
- Image similarity matching
- QR-code labels for found-item storage
- Campus location map integration
- Analytics dashboard and reporting exports

### Architecture Evolution

- Refactor to Spring Boot and Spring Security
- Introduce RESTful APIs
- Build a responsive React or Angular frontend
- Add Redis caching
- Introduce Elasticsearch for advanced search
- Use Docker for portable deployment
- Deploy with a CI/CD pipeline
- Adopt infrastructure-as-code
- Add centralized logging and monitoring
- Introduce connection pooling and performance tuning

### Engineering Quality

- Automated unit and integration tests
- Database migration and seed scripts
- API and database documentation
- Role-based authorization filters
- Password hashing and secure credential management
- Pagination and sorting
- Internationalization and accessibility support
- Comprehensive audit trails
- Production-grade exception handling
- Automated test coverage reporting

---

## 🤝 Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch:

```bash
git checkout -b feature/your-feature-name
```

3. Make focused, documented changes.
4. Test the feature in a local Eclipse/Tomcat/MySQL environment.
5. Commit with a clear message.
6. Open a Pull Request describing the problem, implementation, and test coverage.

---

## 📄 License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Built to organize campus lost-and-found operations through a secure, scalable, role-based Java web application.
</p>
