<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authentication - Notes App</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>Welcome to Notes App</h1>
        <p class="subtitle">Sign up and sign in from one page</p>
    </div>

    <c:if test="${not empty signupError}">
        <div class="alert alert-error global-alert">${signupError}</div>
    </c:if>
    <c:if test="${not empty loginError}">
        <div class="alert alert-error global-alert">${loginError}</div>
    </c:if>

    <div class="auth-grid">
        <section class="auth-box" id="signup">
            <h2>Create Account</h2>
            <form method="POST" action="/app/signup">
                <div class="form-group">
                    <label for="signupEmail">Gmail</label>
                    <input id="signupEmail" name="email" type="email" required placeholder="example@gmail.com" value="${signupEmail}">
                </div>
                <div class="form-group">
                    <label for="signupUsername">Username</label>
                    <input id="signupUsername" name="username" type="text" required minlength="3" placeholder="Choose username" value="${signupUsername}">
                </div>
                <div class="form-group">
                    <label for="signupPassword">Password</label>
                    <input id="signupPassword" name="password" type="password" required minlength="6" placeholder="At least 6 characters">
                </div>
                <button class="btn btn-primary" type="submit">Sign Up</button>
            </form>
        </section>

        <section class="auth-box" id="signin">
            <h2>Sign In</h2>
            <form method="POST" action="/app/login">
                <div class="form-group">
                    <label for="loginIdentity">Email or Username</label>
                    <input id="loginIdentity" name="emailOrUsername" type="text" required placeholder="example@gmail.com or username" value="${loginIdentity}">
                </div>
                <div class="form-group">
                    <label for="loginPassword">Password</label>
                    <input id="loginPassword" name="password" type="password" required placeholder="Enter password">
                </div>
                <button class="btn btn-secondary" type="submit">Sign In</button>
            </form>
        </section>
    </div>

    <div class="auth-back-link">
        <a href="/app">Back to Home</a>
    </div>
</div>
</body>
</html>
