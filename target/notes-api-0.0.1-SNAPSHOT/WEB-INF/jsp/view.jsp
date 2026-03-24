<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${note.title} - Notes App</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>View Note</h1>
        <p class="subtitle">Logged in as ${authUsername}</p>
        <form method="POST" action="/app/logout" class="logout-form">
            <button class="btn btn-secondary" type="submit">Logout</button>
        </form>
    </div>

    <div class="view-container">
        <div class="note-view">
            <h2>${note.title}</h2>
            
            <div class="note-metadata">
                <div class="metadata-item">
                    <span class="label">Created:</span>
                    <span class="value">${note.createdAt}</span>
                </div>
                <div class="metadata-item">
                    <span class="label">Last Updated:</span>
                    <span class="value">${note.updatedAt}</span>
                </div>
            </div>

            <div class="note-body">
                <p>${note.content}</p>
            </div>

            <div class="view-actions">
                <a href="/app/notes/${note.id}/edit" class="btn btn-primary">Edit</a>
                <a href="/app/notes" class="btn btn-secondary">Back to Notes</a>
                <a href="/app/notes/${note.id}/delete" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this note?')">Delete</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
