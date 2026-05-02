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
            <c:when test="${book.id != null}">
                <form method="post" action="${pageContext.request.contextPath}/books/edit/${book.id}">
            </c:when>
            <c:otherwise>
                <form method="post" action="${pageContext.request.contextPath}/books/add">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label>Book Title *</label>
                <input type="text" name="title" value="${book.title}" placeholder="Enter book title" required/>
            </div>
            <div class="form-group">
                <label>Genre *</label>
                <input type="text" name="genre" value="${book.genre}" placeholder="e.g. Fantasy, Fiction" required/>
            </div>
            <div class="form-group">
                <label>Price (₹) *</label>
                <input type="number" name="price" value="${book.price}" placeholder="e.g. 299" step="0.01" required/>
            </div>
            <div class="form-group">
                <label>Publication Year</label>
                <input type="number" name="publicationYear" value="${book.publicationYear}" placeholder="e.g. 2001"/>
            </div>
            <div class="form-group">
                <label>Author *</label>
                <select name="author.id" required>
                    <option value="">-- Select Author --</option>
                    <c:forEach var="author" items="${authors}">
                        <option value="${author.id}"
                            <c:if test="${book.author != null && book.author.id == author.id}">selected</c:if>>
                            ${author.name}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-buttons">
                <button type="submit" class="btn btn-primary">💾 Save Book</button>
                <a href="${pageContext.request.contextPath}/books/list" class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>
<footer><p>Library Management System &copy; 2024</p></footer>
</body>
</html>
