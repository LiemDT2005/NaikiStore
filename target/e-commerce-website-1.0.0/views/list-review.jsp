<%-- 
    Document   : list-review
    Created on : Oct 28, 2025, 10:06:32 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!-- Comment Section -->
<hr class="my-4">
<div class="d-flex justify-content-between align-items-center mb-3">
    <h4>Customer Reviews (${totalReviews})</h4>

    <!-- ⭐ Dropdown filter + Clear -->
    <form action="product" method="get" class="d-flex align-items-center">
        <input type="hidden" name="view" value="detail">
        <input type="hidden" name="productId" value="${productId}">

        <label for="ratingFilter" class="me-2 fw-semibold text-secondary">Filter by rating:</label>
        <select id="ratingFilter" name="rating" class="form-select form-select-sm me-2" style="width: 160px;" onchange="this.form.submit()">
            <option value="">All ratings</option>
            <option value="5" ${param.rating == '5' ? 'selected' : ''}>★★★★★ (5 stars)</option>
            <option value="4" ${param.rating == '4' ? 'selected' : ''}>★★★★☆ (4 stars)</option>
            <option value="3" ${param.rating == '3' ? 'selected' : ''}>★★★☆☆ (3 stars)</option>
            <option value="2" ${param.rating == '2' ? 'selected' : ''}>★★☆☆☆ (2 stars)</option>
            <option value="1" ${param.rating == '1' ? 'selected' : ''}>★☆☆☆☆ (1 star)</option>
        </select>
    </form>
</div>

<!-- Review list -->
<c:choose>
    <c:when test="${not empty listReview}">
        <c:forEach var="fb" items="${listReview}">
            <div class="border p-3 rounded mb-3">
                <div class="d-flex justify-content-between">
                    <strong>${fb.customerName}</strong>
                    <small class="text-muted">
                        ${fn:substring(fb.createdAt, 8, 10)}/${fn:substring(fb.createdAt, 5, 7)}/${fn:substring(fb.createdAt, 0, 4)}
                    </small>
                </div>

                <div>
                    <c:forEach var="i" begin="1" end="5">
                        <c:choose>
                            <c:when test="${i <= fb.rating}">
                                <i class="bi bi-star-fill text-warning"></i>
                            </c:when>
                            <c:when test="${i - 0.5 <= fb.rating}">
                                <i class="bi bi-star-half text-warning"></i>
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-star text-warning"></i>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                    <span class="ms-2 text-muted">${fb.rating}/5</span>
                </div>

                <p class="mt-2 mb-0">${fb.comment}</p>
            </div>
        </c:forEach>
    </c:when>
    <c:otherwise>
        <p class="text-muted">No reviews yet. Be the first to comment!</p>
    </c:otherwise>
</c:choose>