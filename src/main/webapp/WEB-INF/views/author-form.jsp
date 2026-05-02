<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>${pageTitle}</title>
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
    <div class="form-container">
        <h2>${pageTitle}</h2>

        <c:choose>
            <c:when test="${author.id != null}">
                <form method="post" action="${pageContext.request.contextPath}/authors/edit/${author.id}">
            </c:when>
            <c:otherwise>
                <form method="post" action="${pageContext.request.contextPath}/authors/add">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label>Author Name *</label>
                <input type="text" name="name" value="${author.name}" placeholder="Enter full name" required/>
            </div>
            <div class="form-group">
                <label>Nationality *</label>
                <input type="text" name="nationality" value="${author.nationality}" placeholder="e.g. British, Indian" required/>
            </div>
            <div class="form-group">
                <label>Birth Year</label>
                <input type="number" name="birthYear" value="${author.birthYear}" placeholder="e.g. 1965"/>
            </div>
            <div class="form-buttons">
                <button type="submit" class="btn btn-primary">💾 Save Author</button>
                <a href="${pageContext.request.contextPath}/authors/list" class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
