<%-- 
    Document   : orderDetailManagement
    Created on : Nov 11, 2025, 7:14:02 PM
    Author     : Dang Thanh Liem - CE190697
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Order Detail</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-order-detail.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manage.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">


    </head>
    <body class="ttr-opened-sidebar ttr-pinned-sidebar">
        <jsp:include page="/components/common/sidebar.jsp"/>

        <div id="content-area" class="main-content">
            <main class="ttr-wrapper">
                <div class="container-fluid">
                    <div class="db-breadcrumb d-flex justify-content-between align-items-center">
                        <h4 class="breadcrumb-title mb-0">Order Detail</h4>
                    </div>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>

                    <c:if test="${empty order}">
                        <div class="widget-box">Order not found.</div>
                    </c:if>

                    <c:if test="${not empty order}">
                        <div class="widget-box mb-4">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h5 class="mb-2">Order Information</h5>
                                    <div class="text-muted">Order ID: <strong>#${order.orderID}</strong></div>
                                    <div class="text-muted">Order Date:
                                        <strong><fmt:formatDate value="${order.createdAt}" pattern="dd-MM-yyyy HH:mm"/></strong>
                                    </div>
                                </div>
                                <div class="d-flex gap-2">
                                    <c:choose>
                                        <c:when test="${order.status eq 'waiting'}">
                                            <span class="badge rounded-pill bg-warning text-dark px-3 py-2">Waiting</span>
                                        </c:when>
                                        <c:when test="${order.status eq 'confirming'}">
                                            <span class="badge rounded-pill bg-secondary px-3 py-2">Confirming</span>
                                        </c:when>
                                        <c:when test="${order.status eq 'shipping'}">
                                            <span class="badge rounded-pill bg-primary px-3 py-2">Shipping</span>
                                        </c:when>
                                        <c:when test="${order.status eq 'completed'}">
                                            <span class="badge rounded-pill bg-success px-3 py-2">Completed</span>
                                        </c:when>
                                        <c:when test="${order.status eq 'cancelled'}">
                                            <span class="badge rounded-pill bg-danger px-3 py-2">Cancelled</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge rounded-pill bg-dark px-3 py-2">${order.status}</span>
                                        </c:otherwise>
                                    </c:choose>

                                    <c:if test="${order.status ne 'completed' && order.status ne 'cancelled'}">
                                        <button class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#updateStatusModal">
                                            <i class="bi bi-pencil-square"></i> Update
                                        </button>
                                    </c:if>
                                </div>
                            </div>

                            <hr/>

                            <div class="row g-4">
                                <div class="col-lg-6">
                                    <div class="card shadow-sm">
                                        <div class="card-header bg-dark text-white">
                                            <strong>Payment & Summary</strong>
                                        </div>
                                        <div class="card-body">
                                            <p class="mb-2"><strong>Payment Method:</strong>
                                                <c:choose>
                                                    <c:when test="${order.paymentMethod eq 'cash'}">
                                                        <span class="badge bg-secondary">Cash</span>
                                                    </c:when>
                                                    <c:when test="${order.paymentMethod eq 'bank transfer'}">
                                                        <span class="badge bg-info text-dark">Bank Transfer</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-light text-dark">${order.paymentMethod}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </p>
                                            <p class="mb-2"><strong>Total Price:</strong>
                                                <span class="text-danger fw-bold">
                                                    <fmt:formatNumber value="${order.totalPrice}" groupingUsed="true" minFractionDigits="0" maxFractionDigits="0"/> ₫
                                                </span>
                                            </p>
                                            <p class="mb-2"><strong>Voucher ID:</strong>
                                                <c:out value="${order.voucherID != null ? order.voucherID : '—'}"/>
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <div class="card shadow-sm">
                                        <div class="card-header bg-secondary text-white">
                                            <strong>Customer & Shipping</strong>
                                        </div>
                                        <div class="card-body">
                                            <p class="mb-2"><strong>Customer ID:</strong> <c:out value="${order.customerID}"/></p>
                                            <p class="mb-2"><strong>Customer Name:</strong> <c:out value="${customer.customerName}"/></p>
                                            <p class="mb-2"><strong>Phone:</strong> <c:out value="${order.phone}"/></p>
                                            <p class="mb-0"><strong>Address:</strong> <c:out value="${order.address}"/></p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="widget-box">
                            <h5 class="mb-3">Product Details</h5>

                            <c:if test="${empty orderDetails}">
                                <div class="alert alert-info mb-0">No order items.</div>
                            </c:if>

                            <c:if test="${not empty orderDetails}">
                                <div class="table-wrap">
                                    <table class="table table-striped table-hover table-products mb-0">
                                        <thead class="table-light">
                                            <tr>
                                                <th class="col-index">No.</th>
                                                <th class="col-product">Product</th>
                                                <th class="col-color">Color</th>
                                                <th class="col-size">Size</th>
                                                <th class="col-price">Price</th>
                                                <th class="col-qty">Qty</th>
                                                <th class="col-img">Image</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="detail" items="${orderDetails}" varStatus="loop">
                                                <%-- Fallback ảnh nếu URL rỗng hoặc lỗi --%>
                                                <c:set var="imgUrl" value="${empty detail.imageURL ? (pageContext.request.contextPath += '/assets/img/no-image.png') : detail.imageURL}"/>

                                                <tr>
                                                    <td class="col-index">${loop.index + 1}</td>
                                                    <td class="col-product">
                                                        <div class="fw-semibold">${detail.productName}</div>
                                                        <div class="small text-muted">Variant ID: ${detail.productVariantId}</div>
                                                    </td>
                                                    <td class="col-color">
                                                        <span class="color-pill">
                                                            <span class="color-swatch"
                                                                  style="background:
                                                                  <c:out value='${detail.color}'/>;
                                                                  /* nếu color là tên không hợp lệ CSS, swatch vẫn hiển thị màu nhạt */
                                                                  "></span>
                                                            <span>${detail.color}</span>
                                                        </span>
                                                    </td>
                                                    <td class="col-size">
                                                        <span class="badge bg-light text-dark px-3 py-2">${detail.size}</span>
                                                    </td>
                                                    <td class="col-price text-mono">
                                                        <fmt:formatNumber value="${detail.price}" groupingUsed="true" minFractionDigits="0" maxFractionDigits="0" /> ₫
                                                    </td>
                                                    <td class="col-qty">
                                                        <span class="badge bg-secondary px-3">${detail.quantity}</span>
                                                    </td>
                                                    <td class="col-img">
                                                        <img class="product-img"
                                                             src="${imgUrl}"
                                                             alt="Product Image"
                                                             onerror="this.src='${pageContext.request.contextPath}/assets/img/no-image.png'">
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>

                                        <%-- (Tuỳ chọn) hiển thị subtotal từ server nếu có tính sẵn --%>
                                        <c:if test="${not empty order.totalPrice}">
                                            <tfoot>
                                                <tr>
                                                    <td colspan="4" class="tfoot-label">Subtotal</td>
                                                    <td class="col-price text-mono">
                                                        <fmt:formatNumber value="${order.totalPrice}" groupingUsed="true" minFractionDigits="0" maxFractionDigits="0" /> ₫
                                                    </td>
                                                    <td colspan="2"></td>
                                                </tr>
                                            </tfoot>
                                        </c:if>
                                    </table>
                                </div>
                            </c:if>
                        </div>

                    </c:if>
                </div>
            </main>
        </div>

        <!-- Update Status Modal -->
        <!-- Update Status Modal -->
        <div class="modal fade" id="updateStatusModal" tabindex="-1" aria-labelledby="updateStatusModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <form action="${pageContext.request.contextPath}/adminOrder" method="post" class="modal-content border-0 shadow">
                    <div class="modal-header bg-dark text-white">
                        <h5 class="modal-title d-flex align-items-center gap-2">
                            <i class="bi bi-pencil-square"></i>
                            Update Order Status
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body bg-light">
                        <input type="hidden" name="orderId" value="${order.orderID}" />
                        <div class="mb-3">
                            <label for="statusSelect" class="form-label fw-semibold">Select New Status:</label>
                            <select class="form-select form-select-lg border-0 shadow-sm" name="status" id="statusSelect" required>
                                <!-- JS sẽ build option hợp lệ -->
                            </select>
                        </div>

                        <div class="alert alert-info small mb-0" role="alert">
                            <i class="bi bi-info-circle me-1"></i>
                            Allowed transitions:
                            <ul class="mb-0 ms-3">
                                <li><code>waiting</code> → <code>confirming</code> / <code>cancelled</code></li>
                                <li><code>confirming</code> → <code>shipping</code> / <code>cancelled</code></li>
                                <li><code>shipping</code> → <code>completed</code></li>
                            </ul>
                        </div>
                    </div>

                    <div class="modal-footer bg-white">
                        <button type="submit" class="btn btn-primary px-4">
                            <i class="bi bi-check2-circle me-1"></i> Update
                        </button>
                        <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                            <i class="bi bi-x-circle me-1"></i> Cancel
                        </button>
                    </div>
                </form>
            </div>
        </div>


        <script src="${pageContext.request.contextPath}/assets/js/bootstrap.bundle.min.js"></script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const statusFlow = {
                    'waiting': ['confirming', 'cancelled'],
                    'confirming': ['shipping', 'cancelled'],
                    'shipping': ['completed'],
                    'completed': [],
                    'cancelled': []
                };

                const current = '${order.status}';
                const select = document.getElementById('statusSelect');
                const submitBtn = document.querySelector('#updateStatusModal button[type="submit"]');

                if (select) {
                    select.innerHTML = '';
                    const nextStates = statusFlow[current] || [];

                    if (nextStates.length > 0) {
                        nextStates.forEach(s => {
                            const opt = document.createElement('option');
                            opt.value = s;
                            opt.textContent = s.charAt(0).toUpperCase() + s.slice(1);
                            select.appendChild(opt);
                        });
                        submitBtn.disabled = false;
                    } else {
                        const opt = document.createElement('option');
                        opt.textContent = 'No valid transitions available';
                        opt.disabled = true;
                        select.appendChild(opt);
                        submitBtn.disabled = true;
                    }
                }
            });
        </script>

    </body>
</html>