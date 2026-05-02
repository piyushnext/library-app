<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Books List</title>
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
        <h2>📖 All Books</h2>
        <a href="${pageContext.request.contextPath}/books/add" class="btn btn-primary">+ Add New Book</a>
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
                <th>Title</th>
                <th>Genre</th>
                <th>Price (₹)</th>
                <th>Year</th>
                <th>Author</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="book" items="${books}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${book.title}</td>
                    <td><span class="badge">${book.genre}</span></td>
                    <td>${book.price}</td>
                    <td>${book.publicationYear}</td>
                    <td>${book.author.name}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/books/edit/${book.id}" class="btn btn-edit">Edit</a>
                        <a href="${pageContext.request.contextPath}/books/delete/${book.id}"
                           class="btn btn-delete"
                           onclick="return confirm('Delete this book?')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty books}">
                <tr><td colspan="7" class="empty">No books found. Add one!</td></tr>
            </c:if>
        </tbody>
    </table>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
