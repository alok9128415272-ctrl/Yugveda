# Yugveda Ayurvedic Website

Yugveda is a beginner-friendly full-stack Java web project for an Ayurvedic company website. It uses HTML5, CSS3, JavaScript, Bootstrap 5, JSP, Servlet, JDBC, MySQL, and Apache Tomcat.

## 1. What You Are Building

Theory:
Ek website ke 3 main parts hote hain:

- Frontend: jo user browser me dekhta hai. Is project me HTML, CSS, Bootstrap, JavaScript, JSP.
- Backend: jo request process karta hai. Is project me Java Servlet.
- Database: jahan data save hota hai. Is project me MySQL.

Yugveda me customer products dekh sakta hai, register/login kar sakta hai, product enquiry bhej sakta hai, aur contact form submit kar sakta hai. Admin products add/delete kar sakta hai.
Admin contact messages delete kar sakta hai aur product enquiries ka status update/delete kar sakta hai.

## 2. Folder Structure

VS Code me `C:\Users\A9128\OneDrive\Documents\New project\Yugveda` folder open karo.

```text
Yugveda/
├── src/
│   ├── controller/   Servlet classes
│   ├── dao/          Database query classes
│   ├── model/        Data classes
│   ├── util/         DB connection helper
│   └── filter/       Admin protection filter
├── WebContent/
│   ├── css/          Styling
│   ├── js/           JavaScript
│   ├── images/       Local images, if you add later
│   ├── jsp/          Public JSP pages
│   ├── admin/        Admin JSP pages
│   ├── user/         Customer JSP pages
│   ├── index.jsp     Home page
│   └── WEB-INF/
│       └── web.xml   Servlet mapping file
├── database/
│   └── yugveda.sql   MySQL database script
├── lib/              Put MySQL connector jar here
└── README.md
```

## 3. Install Tools

Install these:

- JDK 17 or above
- VS Code
- Extension Pack for Java in VS Code
- Community Server Connectors extension in VS Code
- Apache Tomcat 9
- XAMPP
- MySQL Connector/J jar
- Git

Important:
This code uses `javax.servlet.*`, so use Tomcat 9. If you use Tomcat 10, imports must change from `javax.servlet` to `jakarta.servlet`.

## 4. Database Setup

1. Start XAMPP.
2. Start Apache and MySQL.
3. Open phpMyAdmin: `http://localhost/phpmyadmin`
4. Click SQL tab.
5. Open `database/yugveda.sql`.
6. Copy full SQL and run it.

Simple SQL explanation in Hinglish:

```sql
CREATE DATABASE IF NOT EXISTS yugveda_db;
```

Ye database banata hai. Database ek container hai jisme tables rahenge.

```sql
USE yugveda_db;
```

Ye MySQL ko bolta hai ki ab isi database ke andar kaam karna hai.

```sql
CREATE TABLE users (...);
```

Ye customer registration ka data store karega.

```sql
CREATE TABLE products (...);
```

Ye product name, description, price, ingredients, benefits, image URL store karega.

```sql
INSERT INTO admins (username, password) VALUES ('admin', 'admin123');
```

Ye demo admin login create karta hai.

Practice:
phpMyAdmin me `products` table open karo and sample products check karo.

## 5. MySQL Connector Setup

Download MySQL Connector/J from MySQL official site. Jar file ka name usually `mysql-connector-j-8.x.x.jar` hota hai.

Place it here:

```text
Yugveda/lib/mysql-connector-j-8.x.x.jar
```

Why:
Java directly MySQL se baat nahi kar sakta. JDBC driver bridge ka kaam karta hai.

## 6. Configure Database Credentials

Open:

```text
src/util/DBConnection.java
```

Current settings:

```java
private static final String URL = "jdbc:mysql://localhost:3306/yugveda_db";
private static final String USERNAME = "root";
private static final String PASSWORD = System.getenv().getOrDefault("YUGVEDA_DB_PASSWORD", "");
```

XAMPP me default username `root` and password blank hota hai. Agar tumne password set kiya hai, password code me mat likho. PowerShell me Tomcat start karne se pehle ye command run karo:

```powershell
$env:YUGVEDA_DB_PASSWORD="your_mysql_password"
```

Why:
Database password GitHub par push nahi karna chahiye. Environment variable se password local computer par safe rehta hai.

## 7. Run Project in VS Code with Tomcat

1. Open VS Code.
2. Open folder: `Yugveda`.
3. Make sure JDK is detected.
4. Add Tomcat 9 in Community Server Connectors.
5. Create deployment from this project folder.
6. Make sure Tomcat includes:
   - compiled classes from `src`
   - web files from `WebContent`
   - jars from `lib`
7. Start Tomcat.
8. Open:

```text
http://localhost:8080/Yugveda/
```

Expected output:
Yugveda home page with navbar, hero section, featured products, testimonials, newsletter, and footer.

## 8. Test URLs

```text
http://localhost:8080/Yugveda/
http://localhost:8080/Yugveda/products
http://localhost:8080/Yugveda/jsp/about.jsp
http://localhost:8080/Yugveda/jsp/contact.jsp
http://localhost:8080/Yugveda/user/register.jsp
http://localhost:8080/Yugveda/user/login.jsp
http://localhost:8080/Yugveda/admin/login.jsp
http://localhost:8080/Yugveda/admin/products
http://localhost:8080/Yugveda/admin/enquiries
http://localhost:8080/Yugveda/admin/messages
```

Admin login:

```text
username: admin
password: admin123
```

## 9. MVC Explanation

MVC ka full form hai Model View Controller.

- Model: Java classes jo data represent karti hain. Example: `Product.java`, `User.java`
- View: JSP pages jo user ko UI dikhati hain. Example: `products.jsp`
- Controller: Servlet classes jo request handle karti hain. Example: `ProductServlet.java`
- DAO: Database query classes. Example: `ProductDAO.java`

Flow example:

1. User `/products` URL open karta hai.
2. `ProductServlet` request receive karta hai.
3. Servlet `ProductDAO` se products mangta hai.
4. DAO MySQL se data lata hai.
5. Servlet data `products.jsp` ko forward karta hai.
6. JSP browser me product cards show karta hai.

## 10. Common Errors and Fixes

Error: `ClassNotFoundException: com.mysql.cj.jdbc.Driver`

Fix: MySQL connector jar `lib` folder me add karo and Tomcat build path me include karo.

Error: `Access denied for user 'root'@'localhost'`

Fix: `DBConnection.java` me MySQL password correct karo.

Error: `Table yugveda_db.products doesn't exist`

Fix: `database/yugveda.sql` phpMyAdmin me run karo.

Error: `package javax.servlet does not exist`

Fix: Tomcat 9 ka servlet-api jar build path me add karo, ya VS Code Tomcat server correctly configure karo.

Error: Tomcat 10 me servlet error

Fix: Tomcat 9 use karo, because this project uses `javax.servlet`.

## 11. Beginner Practice Tasks

1. Home page tagline change karo.
2. About page me apni real company story add karo.
3. phpMyAdmin me ek new product manually add karo.
4. `/products` page refresh karke dynamic product dekho.
5. Contact form submit karo and `contacts` table me record check karo.
6. Register page se customer account banao.
7. Admin panel me product add and delete test karo.

## 12. Next Improvements

This first version is intentionally beginner-readable. For portfolio polish, next phases should add:

- update product feature
- password hashing
- server-side validation
- local image upload
- GitHub repository setup
- WAR deployment guide
