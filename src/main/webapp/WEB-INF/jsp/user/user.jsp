<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>User Management</title>
    <%@ include file="/WEB-INF/jsp/common/imports.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>
<div class="container-fluid">
    <div class="row mb-3">
        <div class="col">
            <h2>Users</h2>
            <p class="text-muted">
                Search and manage system users.
            </p>
        </div>
        <div class="col-auto">
            <!-- Show only for administrators later -->
            <button type="button" class="btn btn-primary">
                <i class="bi bi-person-plus-fill"></i>
                New User
            </button>
        </div>
    </div>
    <div class="card">
        <div class="card-header">
            User Directory
        </div>
        <div class="card-body">
            <!-- Search controls go here later -->
            <table class="table table-striped table-hover align-middle">
                <thead>
                <tr>
                    <th>Username</th>
                    <th>Name</th>
                    <th>Email Address</th>
                    <th>Status</th>
                    <th class="text-end">Actions</th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td colspan="5" class="text-center text-muted py-4">
                        No users found.
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>
<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>