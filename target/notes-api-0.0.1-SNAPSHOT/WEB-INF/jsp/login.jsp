<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Notes App</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>Login</h1>
        <p class="subtitle">Sign in with your username/email and password</p>
    </div>

    <div class="form-container auth-card">
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form method="POST" action="/app/login">
            <div class="form-group">
                <label for="emailOrUsername">Email or Username</label>
                <input id="emailOrUsername" name="emailOrUsername" type="text" required placeholder="example@gmail.com or username">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input id="password" name="password" type="password" required placeholder="Enter password">
            </div>

            <button class="btn btn-primary" type="submit">Login</button>
        </form>

        <p class="auth-switch">No account? <a href="/app/signup">Create account</a></p>
    </div>
</div>
</body>
</html>
