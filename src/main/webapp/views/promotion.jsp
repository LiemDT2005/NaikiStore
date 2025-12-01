<%-- 
    Document   : promotion
    Created on : 8 Nov 2025, 20:00:06
    Author     : Do Ho Gia Huy - CE191293
--%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!-- PROMOTIONS -->
<c:if test="${not empty sessionScope.listPromotion}">
    <div class="container my-5">
        <h4 class="fw-bold mb-3 text-uppercase">Hot Promotions</h4>

        <c:set var="promotionCount" value="${sessionScope.listPromotion.size()}" />

        <c:choose>
            <%-- Nếu có <= 5 sản phẩm: Hiển thị thẳng không cần carousel --%>
            <c:when test="${promotionCount <= 5}">
                <div class="d-flex justify-content-center flex-wrap gap-4">
                    <c:forEach var="product" items="${sessionScope.listPromotion}">
                        <div class="card product-card text-center shadow-sm position-relative"
                             style="width: 200px; overflow: hidden; cursor: pointer; transition: all 0.3s ease;">

                            <!-- Discount Badge -->
                            <c:if test="${product.discountPercent > 0}">
                                <div class="discount-badge position-absolute"
                                     style="top: 10px; left: 10px; background: #ff4444; color: white;
                                     padding: 5px 10px; border-radius: 5px; font-weight: bold;
                                     font-size: 14px; z-index: 10; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                                    -${product.discountPercent}%
                                </div>
                            </c:if>

                            <img src="${product.imageUrl}" 
                                 class="card-img-top product-img"
                                 alt="${product.productName}"
                                 style="height: 180px; object-fit: cover; transition: transform 0.3s ease;">

                            <div class="card-body bg-white">
                                <h6 class="card-title text-truncate mb-2">${product.productName}</h6>
                                <div class="d-flex justify-content-center align-items-center mb-2">
                                    <c:set var="starAVG" value="${starAVGMap.get(product.productId)}" />
                                    <c:set var="fullStars" value="${starAVG - (starAVG % 1)}" />
                                    <c:set var="halfStar" value="${starAVG % 1 >= 0.5}" />

                                    <c:forEach var="i" begin="1" end="5">
                                        <c:choose>
                                            <c:when test="${i <= fullStars}">
                                                <i class="bi bi-star-fill text-warning"></i>
                                            </c:when>
                                            <c:when test="${halfStar and i == fullStars + 1}">
                                                <i class="bi bi-star-half text-warning"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="bi bi-star text-warning"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:forEach>
                                    <span class="ms-1 small text-muted">(${starAVG})</span>
                                </div>
                                <!-- Price Section -->
                                <c:choose>
                                    <c:when test="${product.discountPercent > 0}">
                                        <!-- Original Price (strikethrough) -->
                                        <p class="mb-1">
                                            <span class="text-muted text-decoration-line-through" style="font-size: 13px;">
                                                <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                            </span>
                                        </p>
                                        <!-- Discounted Price -->
                                        <p class="fw-bold text-danger mb-1" style="font-size: 16px;">
                                            <fmt:formatNumber value="${product.price * (100 - product.discountPercent) / 100}" 
                                                              pattern="#,##0" />đ
                                        </p>
                                    </c:when>
                                    <c:otherwise>
                                        <!-- Regular Price -->
                                        <p class="fw-bold mb-1">
                                            <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                        </p>
                                    </c:otherwise>
                                </c:choose>

                                <small class="text-muted">
                                    Sold: ${product.soldQuantity}
                                </small>
                            </div>

                            <div class="overlay">
                                <a href="${pageContext.request.contextPath}/product?view=detail&productId=${product.productId}" 
                                   class="btn btn-light btn-sm fw-semibold shadow">
                                    <i class="bi bi-eye"></i> View
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>

            <%-- Nếu có > 5 sản phẩm: Hiển thị carousel với 2 slides --%>
            <c:otherwise>
                <div id="promotionCarousel" class="carousel slide" data-bs-ride="false">
                    <div class="carousel-inner">

                        <!-- Slide 1 -->
                        <div class="carousel-item active">
                            <div class="d-flex justify-content-center flex-wrap gap-4">
                                <c:forEach var="product" items="${sessionScope.listPromotion}" varStatus="loop">
                                    <c:if test="${loop.index < 5}">
                                        <div class="card product-card text-center shadow-sm position-relative"
                                             style="width: 200px; overflow: hidden; cursor: pointer; transition: all 0.3s ease;">

                                            <!-- Discount Badge -->
                                            <c:if test="${product.discountPercent > 0}">
                                                <div class="discount-badge position-absolute"
                                                     style="top: 10px; left: 10px; background: #ff4444; color: white;
                                                     padding: 5px 10px; border-radius: 5px; font-weight: bold;
                                                     font-size: 14px; z-index: 10; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                                                    -${product.discountPercent}%
                                                </div>
                                            </c:if>

                                            <img src="${product.imageUrl}" 
                                                 class="card-img-top product-img"
                                                 alt="${product.productName}"
                                                 style="height: 180px; object-fit: cover; transition: transform 0.3s ease;">

                                            <div class="card-body bg-white">
                                                <h6 class="card-title text-truncate mb-2">${product.productName}</h6>
                                                <div class="d-flex justify-content-center align-items-center mb-2">
                                                    <c:set var="starAVG" value="${starAVGMap.get(product.productId)}" />
                                                    <c:set var="fullStars" value="${starAVG - (starAVG % 1)}" />
                                                    <c:set var="halfStar" value="${starAVG % 1 >= 0.5}" />

                                                    <c:forEach var="i" begin="1" end="5">
                                                        <c:choose>
                                                            <c:when test="${i <= fullStars}">
                                                                <i class="bi bi-star-fill text-warning"></i>
                                                            </c:when>
                                                            <c:when test="${halfStar and i == fullStars + 1}">
                                                                <i class="bi bi-star-half text-warning"></i>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="bi bi-star text-warning"></i>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:forEach>
                                                    <span class="ms-1 small text-muted">(${starAVG})</span>
                                                </div>
                                                <!-- Price Section -->
                                                <c:choose>
                                                    <c:when test="${product.discountPercent > 0}">
                                                        <!-- Original Price (strikethrough) -->
                                                        <p class="mb-1">
                                                            <span class="text-muted text-decoration-line-through" style="font-size: 13px;">
                                                                <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                                            </span>
                                                        </p>
                                                        <!-- Discounted Price -->
                                                        <p class="fw-bold text-danger mb-1" style="font-size: 16px;">
                                                            <fmt:formatNumber value="${product.price * (100 - product.discountPercent) / 100}" 
                                                                              pattern="#,##0" />đ
                                                        </p>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <!-- Regular Price -->
                                                        <p class="fw-bold mb-1">
                                                            <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                                        </p>
                                                    </c:otherwise>
                                                </c:choose>

                                                <small class="text-muted">
                                                    Sold: ${product.soldQuantity}
                                                </small>
                                            </div>

                                            <div class="overlay">
                                                <a href="${pageContext.request.contextPath}/product?view=detail&productId=${product.productId}" 
                                                   class="btn btn-light btn-sm fw-semibold shadow">
                                                    <i class="bi bi-eye"></i> View
                                                </a>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Slide 2 -->
                        <div class="carousel-item">
                            <div class="d-flex justify-content-center flex-wrap gap-4">
                                <c:forEach var="product" items="${sessionScope.listPromotion}" varStatus="loop">
                                    <c:if test="${loop.index >= 5 && loop.index < 10}">
                                        <div class="card product-card text-center shadow-sm position-relative"
                                             style="width: 200px; overflow: hidden; cursor: pointer; transition: all 0.3s ease;">

                                            <!-- Discount Badge -->
                                            <c:if test="${product.discountPercent > 0}">
                                                <div class="discount-badge position-absolute"
                                                     style="top: 10px; left: 10px; background: #ff4444; color: white;
                                                     padding: 5px 10px; border-radius: 5px; font-weight: bold;
                                                     font-size: 14px; z-index: 10; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                                                    -${product.discountPercent}%
                                                </div>
                                            </c:if>

                                            <img src="${product.imageUrl}" 
                                                 class="card-img-top product-img"
                                                 alt="${product.productName}"
                                                 style="height: 180px; object-fit: cover; transition: transform 0.3s ease;">

                                            <div class="card-body bg-white">
                                                <h6 class="card-title text-truncate mb-2">${product.productName}</h6>
                                                <div class="d-flex justify-content-center align-items-center mb-2">
                                                    <c:set var="starAVG" value="${starAVGMap.get(product.productId)}" />
                                                    <c:set var="fullStars" value="${starAVG - (starAVG % 1)}" />
                                                    <c:set var="halfStar" value="${starAVG % 1 >= 0.5}" />

                                                    <c:forEach var="i" begin="1" end="5">
                                                        <c:choose>
                                                            <c:when test="${i <= fullStars}">
                                                                <i class="bi bi-star-fill text-warning"></i>
                                                            </c:when>
                                                            <c:when test="${halfStar and i == fullStars + 1}">
                                                                <i class="bi bi-star-half text-warning"></i>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="bi bi-star text-warning"></i>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:forEach>
                                                    <span class="ms-1 small text-muted">(${starAVG})</span>
                                                </div>
                                                <!-- Price Section -->
                                                <c:choose>
                                                    <c:when test="${product.discountPercent > 0}">
                                                        <!-- Original Price (strikethrough) -->
                                                        <p class="mb-1">
                                                            <span class="text-muted text-decoration-line-through" style="font-size: 13px;">
                                                                <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                                            </span>
                                                        </p>
                                                        <!-- Discounted Price -->
                                                        <p class="fw-bold text-danger mb-1" style="font-size: 16px;">
                                                            <fmt:formatNumber value="${product.price * (100 - product.discountPercent) / 100}" 
                                                                              pattern="#,##0" />đ
                                                        </p>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <!-- Regular Price -->
                                                        <p class="fw-bold mb-1">
                                                            <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                                        </p>
                                                    </c:otherwise>
                                                </c:choose>

                                                <small class="text-muted">
                                                    Sold: ${product.soldQuantity}
                                                </small>
                                            </div>

                                            <div class="overlay">
                                                <a href="${pageContext.request.contextPath}/product?view=detail&productId=${product.productId}" 
                                                   class="btn btn-light btn-sm fw-semibold shadow">
                                                    <i class="bi bi-eye"></i> View
                                                </a>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>

                    </div>

                    <!-- Navigation Arrows (chỉ hiện khi có > 5 sản phẩm) -->
                    <span class="custom-arrow left" data-bs-target="#promotionCarousel" data-bs-slide="prev">
                        <i class="bi bi-arrow-left"></i>
                    </span>
                    <span class="custom-arrow right" data-bs-target="#promotionCarousel" data-bs-slide="next">
                        <i class="bi bi-arrow-right"></i>
                    </span>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</c:if>