# Spring MVC Hibernate Student Application

A simple Java web application built with Spring MVC 5, Hibernate 5, JSP, and MySQL. It supports a basic login, student registration, and viewing registered students.

## Features

- User login
- Student registration
- Student list view
- Hibernate-based MySQL persistence
- JSP views

## Technology Stack

- Java 17
- Spring MVC 5.3.39
- Hibernate 5.6.15
- MySQL Connector/J 8.4
- JSP and Servlet API 4.0
- Apache Maven
- Apache Tomcat 9

## Prerequisites

- JDK 17
- Maven 3.6 or newer
- MySQL Server
- Apache Tomcat 9

## Database Configuration

The application uses the settings in `src/main/resources/hibernate.cfg.xml`.

By default, it connects to:

- Host: `localhost`
- Port: `3306`
- Database: `studentdb`
- Username: `root`
- Password: empty

Update these values if your MySQL credentials differ:

```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3306/studentdb?createDatabaseIfNotExist=true&amp;useSSL=false&amp;serverTimezone=UTC</property>
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password"></property>
```

Hibernate will create or update the required database schema automatically.

## Build

Run this command from the project root:

```bash
mvn clean package
```

The deployable WAR file will be created at:

```text
target/SpringMVCHibernate.war
```

## Run

1. Start MySQL.
2. Deploy `target/SpringMVCHibernate.war` to Tomcat 9.
3. Start Tomcat.
4. Open `http://localhost:8080/SpringMVCHibernate/`.

You can also configure this project directly in Eclipse or another IDE with Maven and Tomcat support.

## Demo Login

The application currently uses fixed login credentials:

- Username: `yogita`
- Password: `a123`

## Main Application Routes

| Method | Route | Description |
|---|---|---|
| GET | `/login` | Display the login page |
| POST | `/login` | Authenticate the demo user |
| GET | `/register` | Display the student registration form |
| POST | `/saveStudent` | Save a student |
| GET | `/viewStudents` | Display all registered students |

## Project Structure

```text
src/main/java/com/cdac/
├── Student.java
├── StudentController.java
└── StudentDao.java

src/main/resources/
└── hibernate.cfg.xml

src/main/webapp/
├── index.jsp
└── WEB-INF/
    ├── spring-servlet.xml
    ├── web.xml
    └── views/
        ├── login.jsp
        ├── register.jsp
        ├── success.jsp
        └── view.jsp
```
