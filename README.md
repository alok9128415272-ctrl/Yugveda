# Yugveda Ayurvedic Website

Yugveda is a full-stack Ayurvedic product and customer-management web application built with Java, JSP, Servlets, JDBC, MySQL, HTML, CSS, JavaScript, and Bootstrap.

## Features

### Customer

- Browse Ayurvedic products
- Create an account and log in
- Submit product enquiries
- Send messages through the contact form

### Admin

- Add and remove products
- Review product enquiries
- Update enquiry status
- Review and remove contact messages
- Access protected admin pages

## Technology Stack

- **Frontend:** HTML5, CSS3, JavaScript, Bootstrap 5, JSP
- **Backend:** Java Servlets and JDBC
- **Database:** MySQL
- **Server:** Apache Tomcat 9
- **Architecture:** MVC with DAO pattern

## Project Structure

```text
Yugveda/
├── src/
│   ├── controller/   Servlet controllers
│   ├── dao/          Database access classes
│   ├── model/        Application models
│   ├── util/         Database connection helper
│   └── filter/       Authentication filters
├── WebContent/
│   ├── css/
│   ├── js/
│   ├── images/
│   ├── jsp/
│   ├── admin/
│   ├── user/
│   ├── index.jsp
│   └── WEB-INF/web.xml
├── database/
│   └── yugveda.sql
├── lib/
└── README.md
```

## Prerequisites

Install the following tools:

- JDK 17 or newer
- Apache Tomcat 9
- MySQL or XAMPP
- MySQL Connector/J
- VS Code or another Java IDE
- Git

> This project uses `javax.servlet.*`, so Tomcat 9 is recommended. Tomcat 10 uses the `jakarta.servlet.*` namespace.

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/alok9128415272-ctrl/Yugveda.git
cd Yugveda
```

### 2. Create the database

1. Start MySQL.
2. Open phpMyAdmin or MySQL Workbench.
3. Import `database/yugveda.sql`.
4. Confirm that the `yugveda_db` database and its tables were created.

### 3. Add the MySQL driver

Download MySQL Connector/J and place its JAR file inside the `lib/` directory. Add it to the application build path and Tomcat deployment.

### 4. Configure database access

The application reads the database password from the `YUGVEDA_DB_PASSWORD` environment variable.

PowerShell example:

```powershell
$env:YUGVEDA_DB_PASSWORD="your_mysql_password"
```

Do not commit real passwords, API keys, or production credentials to GitHub.

### 5. Run the application

1. Add Apache Tomcat 9 to your IDE.
2. Deploy the project to Tomcat.
3. Start the server.
4. Open:

```text
http://localhost:8080/Yugveda/
```

## Main Routes

```text
/Yugveda/
/Yugveda/products
/Yugveda/jsp/about.jsp
/Yugveda/jsp/contact.jsp
/Yugveda/user/register.jsp
/Yugveda/user/login.jsp
/Yugveda/admin/login.jsp
```

## Architecture

The application follows MVC:

1. A user sends a request.
2. A servlet controller receives it.
3. A DAO reads or writes MySQL data.
4. The controller forwards data to a JSP page.
5. The JSP renders the response.

## Security Notes

- Never use sample or default admin credentials in production.
- Change all seeded credentials immediately after local setup.
- Store passwords as strong hashes, never as plain text.
- Validate and sanitize all server-side inputs.
- Use parameterized SQL queries.
- Protect admin routes with authentication and authorization.
- Use HTTPS and secure cookies in production.

## Planned Improvements

- Password hashing
- Stronger server-side validation
- Product editing
- Image upload validation
- Automated tests
- Production deployment configuration

## Author

**Alok Kumar**  
B.Tech Computer Engineering graduate and aspiring Software Developer

- GitHub: [alok9128415272-ctrl](https://github.com/alok9128415272-ctrl)
- LinkedIn: [Alok Kumar](https://www.linkedin.com/in/alok-kumar-6b16232b9)
