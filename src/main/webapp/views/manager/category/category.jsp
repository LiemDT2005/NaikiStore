<%-- 
    Document   : category
    Created on : Oct 22, 2025, 7:42:48 AM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
a {
    background-color: #f8f9fa;
    font-family: "Poppins", sans-serif;
}
</style>
<!-- Category Nav -->
<div class="nav-bottom text-center py-3" style="margin-left: -20px; margin-right: -20px;">
    <c:if test="${empty sessionScope.listCategory}">
        <div class="alert alert-warning" role="alert">
            No category found.
        </div>
    </c:if>
    <c:if test="${not empty sessionScope.listCategory}">
        <a href="${pageContext.request.contextPath}/product?view=list">All</a>
        <c:forEach var="category" items="${sessionScope.listCategory}">
            <a href="${pageContext.request.contextPath}/product?view=list&category=${category.categoryID}">${category.categoryName}</a>
        </c:forEach>
    </c:if>
</div>
