<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Nexus Dashboard</title>
  <%@ include file="/WEB-INF/jsp/common/imports.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>
<div class="container mt-4">
  <div class="row">
    <div class="col-12">
      <div class="card shadow-sm">
        <div class="card-header">
          <h4 class="mb-0">Dashboard</h4>
        </div>
        <div class="card-body">
          <h2>Welcome to Nexus</h2>
          <p class="text-muted">
            The application has started successfully.
          </p>
          <hr>
          <div class="row">
            <div class="col-md-4">
              <div class="card mb-3">
                <div class="card-body">
                  <h5>Version</h5>
                  <p class="mb-0">
                    0.1.0
                  </p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card mb-3">
                <div class="card-body">
                  <h5>Environment</h5>
                  <p class="mb-0">
                    DEV
                  </p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card mb-3">
                <div class="card-body">
                  <h5>Build</h5>
                  <p class="mb-0">
                    1
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-success mt-3">
            <strong>Success!</strong> Nexus is running.
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>