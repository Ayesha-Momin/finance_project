<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-page">
        <div class="login-card">
            <div class="brand-icon">&#9733;</div>
            <h1>Welcome Back</h1>
            <p class="login-subtitle">Sign in to your FinanceHub dashboard</p>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">&#9888; ${errorMessage}</div>
            </c:if>
            <c:if test="${not empty logoutMessage}">
                <div class="alert alert-success">&#10004; ${logoutMessage}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" class="form-control"
                           placeholder="Enter your username" required autofocus>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary">Sign In</button>
            </form>

            <div class="login-credentials">
                <h3>Demo Credentials</h3>
                <div class="cred-item"><span>admin</span><span>admin123</span></div>
                <div class="cred-item"><span>analyst</span><span>analyst123</span></div>
                <div class="cred-item"><span>viewer</span><span>viewer123</span></div>
            </div>
        </div>
    </div>
</body>
</html>
