<%-- 
    Document   : bestseller
    Created on : Oct 18, 2025, 12:55:07 PM
    Author     : Admin
--%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!-- BEST SELLERS -->
<div class="container my-5">
    <h4 class="fw-bold mb-3 text-uppercase">Best Sellers</h4>

    <div id="bestSellerCarousel" class="carousel slide" data-bs-ride="false">
        <div class="carousel-inner">

            <!-- Slide 1 -->
            <div class="carousel-item active">
                <div class="d-flex justify-content-center flex-wrap gap-4">
                    <c:forEach var="product" items="${listBestSeller}" varStatus="loop">
                        <c:if test="${loop.index < 5}">
                            <div class="card product-card text-center shadow-sm position-relative"
                                 style="width: 200px; overflow: hidden; cursor: pointer; transition: all 0.3s ease;">
                                <!-- Tag -->
                                <div class="bestseller-badge position-absolute"
                                     style="top: 10px; left: 10px; background: #ff9900; color: white;
                                     padding: 5px 10px; border-radius: 5px; font-weight: bold;
                                     font-size: 14px; z-index: 10; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                                    Best Seller
                                </div>

                                <img src="${product.imageUrl}" 
                                     class="card-img-top product-img"
                                     alt="${product.productName}"
                                     style="height: 180px; object-fit: cover; transition: transform 0.3s ease;">
                                <div class="card-body text-center p-3">
                                    <h6 class="fw-semibold text-uppercase text-truncate mb-2">${product.productName}</h6>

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

                                    <div class="small text-muted mb-2">
                                        <strong>Sold: ${product.soldQuantity}</strong>
                                    </div>

                                    <p class="fw-bold ts-6">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                    </p>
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
                    <c:forEach var="product" items="${listBestSeller}" varStatus="loop">
                        <c:if test="${loop.index >= 5 && loop.index < 10}">
                            <div class="card product-card text-center shadow-sm position-relative"
                                 style="width: 200px; overflow: hidden; cursor: pointer; transition: all 0.3s ease;">
                                <!<!-- Tag -->
                                <div class="bestseller-badge position-absolute"
                                     style="top: 10px; left: 10px; background: #ff9900; color: white;
                                     padding: 5px 10px; border-radius: 5px; font-weight: bold;
                                     font-size: 14px; z-index: 10; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                                    Best Seller
                                </div>
                                <img src="${product.imageUrl}" 
                                     class="card-img-top product-img"
                                     alt="${product.productName}"
                                     style="height: 180px; object-fit: cover; transition: transform 0.3s ease;">
                                <div class="card-body text-center p-3">
                                    <h6 class="fw-semibold text-uppercase text-truncate mb-2">${product.productName}</h6>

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

                                    <div class="small text-muted mb-2">
                                        <strong>Sold: ${product.soldQuantity}</strong>
                                    </div>

                                    <p class="fw-bold ts-6">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0" />đ
                                    </p>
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

        <!-- Nút chuyển -->
        <span class="custom-arrow left" data-bs-target="#bestSellerCarousel" data-bs-slide="prev">
            <i class="bi bi-arrow-left"></i>
        </span>
        <span class="custom-arrow right" data-bs-target="#bestSellerCarousel" data-bs-slide="next">
            <i class="bi bi-arrow-right"></i>
        </span>
    </div>
</div> 
