<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - Notes App</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>Create Account</h1>
        <p class="subtitle">Sign up with Gmail, username, and password</p>
    </div>

    <div class="form-container auth-card">
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form method="POST" action="/app/signup">
            <div class="form-group">
                <label for="email">Gmail</label>
                <input id="email" name="email" type="email" required placeholder="example@gmail.com">
            </div>

            <div class="form-group">
                <label for="username">Username</label>
                <input id="username" name="username" type="text" required minlength="3" placeholder="Choose username">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input id="password" name="password" type="password" required minlength="6" placeholder="At least 6 characters">
            </div>

            <button class="btn btn-primary" type="submit">Create Account</button>
        </form>

        <p class="auth-switch">Already have an account? <a href="/app/login">Login</a></p>
    </div>
</div>
</body>
</html>
