<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Library Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="navbar">
    <span class="brand">📚 Library Management System</span>
    <a href="${pageContext.request.contextPath}/books/list">Books</a>
    <a href="${pageContext.request.contextPath}/authors/list">Authors</a>
</div>
<div class="hero">
    <h1>Welcome to the Library</h1>
    <p>Manage your books and authors easily</p>
    <div class="hero-buttons">
        <a href="${pageContext.request.contextPath}/books/list" class="btn btn-primary">📖 View Books</a>
        <a href="${pageContext.request.contextPath}/authors/list" class="btn btn-secondary">✍️ View Authors</a>
    </div>
</div>
<div class="cards-container">
    <div class="card">
        <h2>📖 Books</h2>
        <p>Add, view, edit and manage book records.</p>
        <a href="${pageContext.request.contextPath}/books/list" class="btn btn-primary">Go to Books</a>
    </div>
    <div class="card">
        <h2>✍️ Authors</h2>
        <p>Add, view, edit and manage author records.</p>
        <a href="${pageContext.request.contextPath}/authors/list" class="btn btn-secondary">Go to Authors</a>
    </div>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
