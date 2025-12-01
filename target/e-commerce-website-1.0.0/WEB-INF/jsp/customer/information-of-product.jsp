<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@include file="/components/header/header.jsp"%>

<div class="container mt-5">
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="row">
        <!-- Product Images -->
        <div class="col-md-7 product-images text-center">
            <c:choose>
                <c:when test="${not empty attributeProduct.listImage}">
                    <c:set var="listImage" value="${attributeProduct.listImage}" />
                    <div class="d-flex justify-content-center align-items-start gap-3">
                        <div class="d-flex flex-column align-items-center" style="gap: 20px;">
                            <c:forEach var="img" items="${listImage}">
                                <img src="${img}"
                                     alt="Thumbnail"
                                     class="thumbnail rounded"
                                     style="width: 90px; height: 90px; object-fit: cover; cursor: pointer;"
                                     onclick="changeImage(event, this.src)">
                            </c:forEach>
                        </div>
                        <div>
                            <img src="${listImage[0]}"
                                 alt="Product"
                                 class="img-fluid rounded product-image"
                                 id="mainImage">
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/assets/img/no-image.png"
                         alt="No image available"
                         class="img-fluid rounded mb-3 product-image"
                         id="mainImage">
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Product Details -->
        <div class="col-md-5">
            <h2 class="mb-3">${product.productName}</h2>
            <p class="mb-4">${product.description}</p>

            <div class="mb-3">
                <c:choose>
                    <c:when test="${product.discountPercent > 0}">
                        <!-- Giá gốc có gạch -->
                        <span class="me-2 text-muted" style="text-decoration: line-through;">
                            ${product.getFormattedPrice(product.price)}đ
                        </span>

                        <!-- Giá sau giảm -->
                        <span class="h4 text-danger fw-bold">
                            ${product.getFormattedPrice(product.price * (1 - product.discountPercent/100))}đ
                        </span>
                    </c:when>

                    <c:otherwise>
                        <!-- Không giảm giá -->
                        <span class="h4 me-2">
                            ${product.getFormattedPrice(product.price)}đ
                        </span>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Star Rating (unchanged) -->
            <div class="d-flex align-items-center mb-3">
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
                <span class="ms-2">(${starAVG}) · ${totalReviews} reviews</span>
            </div>

            <!-- Product Options -->
            <div id="productOptions" class="mb-3">
                <!-- Size -->
                <c:if test="${not empty attributeProduct.listSize}">
                    <div class="mb-3">
                        <h5>Size</h5>
                        <c:forEach var="size" items="${attributeProduct.listSize}">
                            <div class="btn-group" role="group">
                                <input type="radio"
                                       name="size"
                                       id="get_size_${size}"
                                       value="${size}"
                                       class="btn-check size-radio"
                                    ${selectedSize == size ? 'checked' : ''}
                                       onchange="checkStock()">
                                <label class="btn btn-outline-dark" for="get_size_${size}">${size}</label>
                            </div>
                        </c:forEach>
                        <div class="mt-2">
                            <a href="${pageContext.request.contextPath}/product?view=hint-size" class="btn btn-info btn-sm">
                                <i class="bi bi-question-circle"></i> How to choose your size
                            </a>
                        </div>
                    </div>
                </c:if>

                <!-- Color -->
                <c:if test="${not empty attributeProduct.listColor}">
                    <div class="mb-2">
                        <h5>Color</h5>
                        <c:forEach var="color" items="${attributeProduct.listColor}">
                            <div class="btn-group" role="group">
                                <input type="radio"
                                       name="color"
                                       id="get_color_${color}"
                                       value="${color}"
                                       class="btn-check color-radio"
                                    ${selectedColor == color ? 'checked' : ''}
                                       onchange="checkStock()">
                                <label class="btn btn-outline-dark" for="get_color_${color}">${color}</label>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>

            <!-- Stock message -->
            <div class="mb-3" id="stockMessage">
                <small class="text-muted">Choose size &amp; Color to see quantity in stock</small>
            </div>

            <!-- Quantity -->
            <div class="mb-4 d-flex align-items-center gap-3">
                <label for="quantity" class="form-label mb-0">Quantity</label>
                <input type="number"
                       class="form-control"
                       name="quantity"
                       id="quantity"
                       value="1"
                       min="1"
                       style="width: 100px;"
                       <c:if test="${stock != null}">max="${stock}"</c:if>/>
            </div>

            <!-- Add to cart -->
            <form id="addToCartForm" method="POST" action="${pageContext.request.contextPath}/cart" class="d-inline">
                <input type="hidden" name="productID" value="${product.productId}">
                <input type="hidden" name="size" id="add_size">
                <input type="hidden" name="color" id="add_color">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="quantity" id="add_quantity" value="1">
                <button type="button" class="btn btn-outline-secondary btn-lg mb-3"
                        onclick="syncAndSubmit('add')">
                    <i class="bi bi-cart-plus"></i> Add to Cart
                </button>
            </form>

            <!-- Buy now -->
            <form id="buyNowForm" method="GET"
                  action="${pageContext.request.contextPath}/order?action=checkout&mode=buyNow"
                  class="d-inline">
                <input type="hidden" name="action" value="checkout">
                <input type="hidden" name="mode" value="buyNow">
                <input type="hidden" name="productID" value="${product.productId}">
                <input type="hidden" name="size" id="buy_size">
                <input type="hidden" name="color" id="buy_color">
                <input type="hidden" name="quantity" id="buy_quantity" value="1">
                <button type="button" class="btn btn-primary btn-lg mb-3"
                        onclick="syncAndSubmit('buy')">
                    <i class="bi bi-cart"></i> Buy Now
                </button>
            </form>

        </div>
    </div>
</div>

<jsp:include page="/views/list-review.jsp" />

<%@include file="/components/message/popup.jsp"%>

<script>
    // Định nghĩa hàm trong window scope để tránh conflict
    window.changeImage = function(event, src) {
        const mainImage = document.getElementById("mainImage");
        if (!mainImage) return;
        const thumbnails = document.querySelectorAll(".thumbnail");
        thumbnails.forEach(t => t.classList.remove("active"));
        if (event && event.target) {
            event.target.classList.add("active");
        }
        mainImage.style.opacity = 0;
        setTimeout(() => {
            mainImage.src = src;
            mainImage.style.opacity = 1;
        }, 150);
    };

    window.getCheckedValue = function(name) {
        const el = document.querySelector('input[name="' + name + '"]:checked');
        return el ? el.value : '';
    };

    // Hàm để tự động lấy stock khi chọn size và color
    window.checkStock = function() {
        const size = window.getCheckedValue('size');
        const color = window.getCheckedValue('color');
        const stockMessageEl = document.getElementById('stockMessage');
        const quantityInput = document.getElementById('quantity');

        // Kiểm tra xem có cần size và color không
        const needSize = document.querySelectorAll('input[name="size"]').length > 0;
        const needColor = document.querySelectorAll('input[name="color"]').length > 0;

        if (!stockMessageEl) return;

        // Nếu chưa chọn đủ size và color
        if ((needSize && !size) || (needColor && !color)) {
            stockMessageEl.innerHTML = '<small class="text-muted">Choose size &amp; Color to see quantity in stock</small>';
            if (quantityInput) {
                quantityInput.removeAttribute('max');
            }
            return;
        }

        // Hiển thị loading
        stockMessageEl.innerHTML = '<small class="text-muted"><i class="bi bi-hourglass-split"></i> Checking stock...</small>';

        // Lấy productId từ hidden field hoặc từ URL
        const productId = ${product.productId};

        // Gọi AJAX để lấy stock
        const url = '${pageContext.request.contextPath}/product?view=getStock&productId=' + productId + '&size=' + encodeURIComponent(size) + '&color=' + encodeURIComponent(color);

        fetch(url)
            .then(response => response.json())
            .then(data => {
                if (data.stock === null) {
                    // Không tìm thấy variant hoặc đã ngừng bán
                    stockMessageEl.innerHTML = '<small class="text-danger">' + (data.message || 'This variant does not exist or has been discontinued.') + '</small>';
                    if (quantityInput) {
                        quantityInput.removeAttribute('max');
                    }
                } else {
                    // Tìm thấy stock
                    const stockNumber = parseInt(data.stock);
                    const formattedStock = new Intl.NumberFormat('vi-VN').format(stockNumber);
                    stockMessageEl.innerHTML = '<small class="text-secondary"><strong>' + formattedStock + '</strong> products left</small>';

                    // Cập nhật max quantity
                    if (quantityInput) {
                        quantityInput.setAttribute('max', stockNumber);
                        const currentQty = parseInt(quantityInput.value) || 1;
                        if (currentQty > stockNumber) {
                            quantityInput.value = stockNumber;
                        }
                    }
                }
            })
            .catch(error => {
                console.error('Error fetching stock:', error);
                stockMessageEl.innerHTML = '<small class="text-danger">Error retrieving stock. Please try again.</small>';
                if (quantityInput) {
                    quantityInput.removeAttribute('max');
                }
            });
    };

    window.syncAndSubmit = function(which) {
        try {
            // Lấy dữ liệu đang chọn
            const size = window.getCheckedValue('size');
            const color = window.getCheckedValue('color');
            const qtyEl = document.getElementById('quantity');
            const quantity = qtyEl ? qtyEl.value : 1;

            // Validate cơ bản (nếu có yêu cầu chọn size/color)
            const needSize = document.querySelectorAll('input[name="size"]').length > 0;
            const needColor = document.querySelectorAll('input[name="color"]').length > 0;

            if (needSize && !size) {
                showAlert('Notification', 'Please choose a size.');
                return;
            }
            if (needColor && !color) {
                showAlert('Notification', 'Please choose a color.');
                return;
            }
            if (!quantity || quantity <= 0) {
                showAlert('Notification', 'Quantity must be at least 1.');
                return;
            }

            if (which === 'add') {
                const addSizeEl = document.getElementById('add_size');
                const addColorEl = document.getElementById('add_color');
                const addQuantityEl = document.getElementById('add_quantity');
                const addForm = document.getElementById('addToCartForm');

                if (addSizeEl) addSizeEl.value = size;
                if (addColorEl) addColorEl.value = color;
                if (addQuantityEl) addQuantityEl.value = quantity;
                if (addForm) {
                    addForm.submit();
                } else {
                    console.error('Add to cart form not found');
                }
            } else if (which === 'buy') {
                // Validate stock trước khi Buy Now
                const quantityInput = document.getElementById('quantity');
                const maxStock = quantityInput ? quantityInput.getAttribute('max') : null;

                if (!maxStock || maxStock === '') {
                    // Chưa có stock info, cần chọn size/color trước
                    if (needSize || needColor) {
                        showAlert('Notification', 'Please select size and color first to check stock availability.');
                        return;
                    }
                } else {
                    const stock = parseInt(maxStock);
                    const qty = parseInt(quantity);

                    if (isNaN(stock) || stock <= 0) {
                        showAlert('Notification', 'This product variant is out of stock.');
                        return;
                    }

                    if (qty > stock) {
                        showAlert('Notification', 'Quantity cannot exceed inventory (' + stock + '). Please reduce quantity.');
                        quantityInput.focus();
                        return;
                    }
                }

                const buySizeEl = document.getElementById('buy_size');
                const buyColorEl = document.getElementById('buy_color');
                const buyQuantityEl = document.getElementById('buy_quantity');
                const buyForm = document.getElementById('buyNowForm');

                if (buySizeEl) buySizeEl.value = size;
                if (buyColorEl) buyColorEl.value = color;
                if (buyQuantityEl) buyQuantityEl.value = quantity;
                if (buyForm) {
                    buyForm.submit();
                } else {
                    console.error('Buy now form not found');
                }
            }
        } catch (error) {
            console.error('Error in syncAndSubmit:', error);
            showAlert('Error', 'An error occurred. Please try again.');
        }
    };

    // Initialize thumbnail active state và kiểm tra stock ban đầu
    document.addEventListener("DOMContentLoaded", function() {
        const firstThumb = document.querySelector(".thumbnail");
        if (firstThumb) {
            firstThumb.classList.add("active");
        }

        // Nếu đã có size và color được chọn (từ URL params), tự động check stock
        const size = window.getCheckedValue('size');
        const color = window.getCheckedValue('color');
        const needSize = document.querySelectorAll('input[name="size"]').length > 0;
        const needColor = document.querySelectorAll('input[name="color"]').length > 0;

        if ((!needSize || size) && (!needColor || color)) {
            window.checkStock();
        }
    });
</script>
<%@include file="/WEB-INF/jsp/customer/Popup.jsp"%>
<%@include file="/components/footer/footer.jsp"%>
