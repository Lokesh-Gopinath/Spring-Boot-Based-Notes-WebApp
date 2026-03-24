<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:choose><c:when test="${note.id != null}">Edit Note</c:when><c:otherwise>Create Note</c:otherwise></c:choose> - Notes App</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1><c:choose><c:when test="${note.id != null}">Edit Note</c:when><c:otherwise>Create New Note</c:otherwise></c:choose></h1>
        <p class="subtitle">Logged in as ${authUsername}</p>
        <form method="POST" action="/app/logout" class="logout-form">
            <button class="btn btn-secondary" type="submit">Logout</button>
        </form>
    </div>

    <div class="form-container">
        <form method="POST" action="<c:choose><c:when test="${note.id != null}">/app/notes/${note.id}/update</c:when><c:otherwise>/app/notes/save</c:otherwise></c:choose>">
            <div class="form-group">
                <label for="title">Title *</label>
                <input type="text" id="title" name="title" value="${note.title}" required maxlength="255" placeholder="Enter note title">
            </div>

            <div class="form-group">
                <label for="content">Content *</label>
                <textarea id="content" name="content" required placeholder="Enter note content..." rows="10">${note.content}</textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <c:choose>
                        <c:when test="${note.id != null}">Update Note</c:when>
                        <c:otherwise>Create Note</c:otherwise>
                    </c:choose>
                </button>
                <a href="/app/notes" class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
