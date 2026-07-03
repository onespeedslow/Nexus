# Nexus

Nexus is a Jakarta EE web application built as a long-term learning and development project. Its purpose is to create a reusable enterprise-style foundation while improving Java, web development, deployment, and software architecture skills.

## Technology Stack

* Java
* Jakarta EE
* JSP
* Servlets
* Payara Server
* IntelliJ IDEA Ultimate
* Bootstrap 5
* jQuery
* Bootstrap Icons
* DataTables
* MySQL (planned)

## Current Features

* Clean enterprise-style package structure
* Configured Payara local server
* Working JSP home page
* Working HelloServlet
* Bootstrap and jQuery integrated
* Bootstrap Icons integrated
* DataTables ready
* Local development environment configured

## Project Structure

```text
src/main/java
    com.nexus
        dao
        form
        servlet
        util
        vo

src/main/resources

src/main/webapp
    css
    js
    images
    fonts
    view
    WEB-INF
```

## Running the Project

1. Open the project in IntelliJ IDEA Ultimate.
2. Start the local Payara server.
3. Deploy the `Nexus:war exploded` artifact.
4. Browse to:

```
http://localhost:8080/Nexus/
```

Servlet test:

```
http://localhost:8080/Nexus/hello
```

## Roadmap

* Connect MySQL
* Build DAO layer
* Implement CRUD operations
* Add authentication and authorization
* Develop reusable utility classes
* Create a reusable Jakarta EE project template
* Improve deployment and DevOps workflow
