<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authors List</title>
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
    <div class="page-header">
        <h2>✍️ All Authors</h2>
        <a href="${pageContext.request.contextPath}/authors/add" class="btn btn-primary">+ Add New Author</a>
    </div>

    <c:if test="${not empty successMsg}">
        <div class="alert alert-success">${successMsg}</div>
    </c:if>
    <c:if test="${not empty errorMsg}">
        <div class="alert alert-error">${errorMsg}</div>
    </c:if>

    <table class="table">
        <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Nationality</th>
                <th>Birth Year</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="author" items="${authors}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${author.name}</td>
                    <td>${author.nationality}</td>
                    <td>${author.birthYear}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/authors/edit/${author.id}" class="btn btn-edit">Edit</a>
                        <a href="${pageContext.request.contextPath}/authors/delete/${author.id}"
                           class="btn btn-delete"
                           onclick="return confirm('Delete this author? This will also delete their books!')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty authors}">
                <tr><td colspan="5" class="empty">No authors found. Add one!</td></tr>
            </c:if>
        </tbody>
    </table>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
