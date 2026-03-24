<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Notes - Notes Taking Application</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>Notes Dashboard</h1>
        <p class="subtitle">Welcome, ${authUsername}</p>
        <form method="POST" action="/app/logout" class="logout-form">
            <button class="btn btn-secondary" type="submit">Logout</button>
        </form>
    </div>

    <div class="content">
        <div class="form-container compact">
            <h2>Create Note</h2>
            <form method="POST" action="/app/notes/save">
                <div class="form-group">
                    <label for="title">Title</label>
                    <input id="title" name="title" type="text" required maxlength="255" placeholder="Enter title">
                </div>
                <div class="form-group">
                    <label for="content">Content</label>
                    <textarea id="content" name="content" required placeholder="Enter content"></textarea>
                </div>
                <button class="btn btn-primary" type="submit">Submit</button>
            </form>
        </div>

        <div class="search-panel">
            <form method="GET" action="/app/notes" class="search-form">
                <div class="form-group search-group">
                    <label for="searchTitle">Search by title</label>
                    <input id="searchTitle" name="title" type="text" value="${searchTitle}" placeholder="Type title keyword">
                </div>
                <button class="btn btn-primary" type="submit">Search</button>
                <a href="/app/notes" class="btn btn-secondary">Reset</a>
            </form>
        </div>

        <c:choose>
            <c:when test="${empty notes}">
                <div class="empty-state">
                    <p>No notes found.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="notes-grid">
                    <c:forEach var="note" items="${notes}">
                        <div class="note-card">
                            <div class="note-header">
                                <h3>${note.title}</h3>
                                <div class="note-actions">
                                    <a href="/app/notes/${note.id}" class="icon-btn" title="View">👁️</a>
                                    <a href="/app/notes/${note.id}/edit" class="icon-btn" title="Edit">✏️</a>
                                    <a href="/app/notes/${note.id}/delete" class="icon-btn delete" title="Delete" onclick="return confirm('Are you sure?')">🗑️</a>
                                </div>
                            </div>
                            <p class="note-content">${note.content}</p>
                            <div class="note-footer">
                                <small class="date">Created: ${note.createdAt}</small>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>
