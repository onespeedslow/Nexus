<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Nexus</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-5.3.8.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/nexus.css">
    <script src="${pageContext.request.contextPath}/js/jquery-4.0.0.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/bootstrap-5.3.8.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/nexus.js"></script>
</head>
<body>
<nav class="navbar navbar-expand-lg bg-dark navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
            Nexus
        </a>
    </div>
</nav>
<main class="container py-5">
    <section class="text-center mb-5">
        <h1 class="display-4 fw-bold">Nexus</h1>
        <p class="lead text-muted">
            A Jakarta EE development project built with Payara, JSP, Servlets, Bootstrap, and jQuery.
        </p>
        <a class="btn btn-primary btn-lg" href="${pageContext.request.contextPath}/hello">
            Test Servlet
        </a>
    </section>
    <section class="row g-4">
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <div class="card-body text-center">
                    <i class="bi bi-cup-hot fs-1"></i>
                    <h5 class="card-title mt-3">Java</h5>
                    <p class="card-text">Structured Java packages for servlets, DAOs, forms, utilities, and value objects.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <div class="card-body text-center">
                    <i class="bi bi-server fs-1"></i>
                    <h5 class="card-title mt-3">Payara</h5>
                    <p class="card-text">Configured local application server with a clean deployment workflow.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <div class="card-body text-center">
                    <i class="bi bi-bootstrap fs-1"></i>
                    <h5 class="card-title mt-3">Bootstrap</h5>
                    <p class="card-text">Local frontend libraries organized for repeatable enterprise-style development.</p>
                </div>
            </div>
        </div>
    </section>
</main>
</body>
</html>