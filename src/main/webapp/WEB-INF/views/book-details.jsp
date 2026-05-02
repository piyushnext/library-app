<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Books with Author Details (INNER JOIN)</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="navbar">
    <span class="brand">📚 Library Management System</span>
    <a href="${pageContext.request.contextPath}/">Home</a>
    <a href="${pageContext.request.contextPath}/books/list">Books</a>
    <a href="${pageContext.request.contextPath}/authors/list">Authors</a>
</div>
<div class="container">
    <h2>📊 Books with Author Details (INNER JOIN Result)</h2>
    <p class="subtitle">This page uses a custom native SQL INNER JOIN query from the repository layer.</p>
    <table class="table">
        <thead>
            <tr>
                <th>#</th>
                <th>Book Title</th>
                <th>Genre</th>
                <th>Price (₹)</th>
                <th>Year</th>
                <th>Author Name</th>
                <th>Nationality</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="row" items="${bookDetails}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${row[1]}</td>
                    <td><span class="badge">${row[2]}</span></td>
                    <td>${row[3]}</td>
                    <td>${row[4]}</td>
                    <td>${row[5]}</td>
                    <td>${row[6]}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
