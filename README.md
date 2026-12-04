# 🐾 Pet Haven – Pet Adoption Management System

A web-based Pet Adoption Management System developed using **Java, JSP, Servlets, JDBC, and MySQL**. The application allows users to browse available pets, register, log in, and submit adoption applications. Administrators can review applications and update their status.

## 🚀 Technology Stack

- **Frontend:** HTML, CSS, JSP
- **Backend:** Java, Servlets, JDBC
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **Build Tool:** Apache Maven
- **Security:** BCrypt password hashing
- **IDE:** Visual Studio Code

## ✨ Features

### User Features
- User registration and login
- Secure password hashing using BCrypt
- Browse available pets
- Submit pet adoption applications
- View personal adoption application status
- Logout functionality

### Admin Features
- Admin login
- View adoption applications
- Review adoption requests
- Approve or reject applications
- Update application statuses

## 📋 Requirements

- JDK 21
- Apache Maven 3.9+
- MySQL Server 8.0+
- Apache Tomcat 10.1
- VS Code with Extension Pack for Java

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
```

Open the downloaded project folder in VS Code.

### 2. Create the Database

1. Open MySQL Workbench.
2. Open the `database.sql` file.
3. Execute the SQL script.

This creates the `pet_adoption` database, required tables, and three sample pets.

### 3. Configure Database Credentials

The database connection is configured in:

`src/main/java/com/petadoption/util/DB.java`

The application supports these environment variables:

- `PET_DB_URL` – Database connection URL
- `PET_DB_USER` – MySQL username
- `PET_DB_PASSWORD` – MySQL password

Default database URL:

```text
jdbc:mysql://localhost:3306/pet_adoption
```

Configure your local MySQL credentials using environment variables. Do not commit real database passwords to GitHub.

### 4. Build the Project

Open the VS Code terminal in the project directory and run:

```bash
java -version
mvn -version
mvn clean package
```

After a successful build, the WAR file will be generated at:

```text
target/pet-adoption.war
```

### 5. Deploy on Apache Tomcat

1. Stop Tomcat if it is already running.
2. Copy `target/pet-adoption.war` into Tomcat's `webapps` folder.
3. Start Tomcat using `bin/startup.bat`.
4. Open the application in your browser:

```text
http://localhost:8080/pet-adoption/
```

5. To stop Tomcat, run `bin/shutdown.bat`.

*Note: If Tomcat uses a different port, replace 8080 with your configured port.*

## 🔐 Create an Admin Account

1. Register a normal user account through the application.
2. Open MySQL Workbench.
3. Execute the following SQL, replacing the example email with your registered email:

```sql
USE pet_adoption;

UPDATE users
SET role = 'ADMIN'
WHERE email = 'your-admin-email@example.com';
```

4. Log in using that account through the admin login page.
5. Open the admin dashboard to manage adoption requests.

## 📁 Project Structure

```text
PetAdoptionSystem/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/petadoption/
│       │       ├── servlet/
│       │       └── util/
│       │
│       └── webapp/
│           └── WEB-INF/
│
├── database.sql
├── pom.xml
├── README.md
└── .gitignore
```

## 🔒 Security Notes

This project is developed for learning and demonstration purposes. Before production deployment, consider adding:

- CSRF protection
- Stronger input validation
- Login rate limiting
- Secure session cookie settings
- Improved logging and monitoring
- A secure administrator account provisioning process

## 📝 Additional Notes

- JSP pages are stored under `WEB-INF` and should be accessed through application URLs.
- Sample pet images are hosted externally and require an internet connection.
- Database credentials must be configured locally and should never be committed to source control.

---

**Project:** Pet Haven – Pet Adoption Management System  
**Developed using:** Java, JSP, Servlets, JDBC, MySQL and Apache Tomcat