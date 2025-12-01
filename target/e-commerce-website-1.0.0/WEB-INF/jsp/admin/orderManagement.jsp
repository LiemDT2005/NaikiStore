<%-- 
    Document   : orderManagement (ADMIN)
    Created on : Oct 10, 2025, 01:35:29 PM
    Author     : Dang Thanh Liem - CE190697
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Management</title>
    <!-- Assets theo dashboard -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/manage.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        body { background-color: #f9fafb; }
        .table th, .table td { vertical-align: middle; }
        .badge { font-size: .9rem; }
        .pagination .page-link { border: none; color: #0d6efd; font-weight: 500; padding: 8px 14px; border-radius: .5rem; }
        .pagination .page-item.active .page-link { background:#0d6efd; color:#fff; font-weight:700; }
        .pagination .page-item.disabled .page-link { color:#ccc; pointer-events:none; }
        .pagination .page-link:hover { background:#e9f3ff; }
        .widget-box { background:#fff; border-radius:12px; box-shadow:0 4px 12px rgba(0,0,0,.05); padding:24px; }
        .db-breadcrumb { margin-bottom: 16px; }
        .db-breadcrumb .breadcrumb-title { font-weight: 600; }
    </style>
</head>
<body class="ttr-opened-sidebar ttr-pinned-sidebar">
<jsp:include page="/components/common/sidebar.jsp"/>

<div id="content-area" class="main-content">
    <main class="ttr-wrapper">
        <div class="container-fluid">
            <div class="db-breadcrumb">
                <h4 class="breadcrumb-title">Order Management</h4>
            </div>

            <div class="widget-box">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                    <c:remove var="error" scope="session"/>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="alert alert-success">${success}</div>
                    <c:remove var="success" scope="session"/>
                </c:if>

                <!-- ========= SEARCH FORM (orderId, customerId, orderDate) ========= -->
                <form class="row g-3 mb-4" method="get" action="${pageContext.request.contextPath}/adminOrder">
                    <div class="col-md-3">
                        <label class="form-label mb-1">Order ID</label>
                        <input type="text" class="form-control" name="orderId"
                               value="<c:out value='${paramOrderId}'/>" placeholder="e.g. 1024">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label mb-1">Customer ID</label>
                        <input type="text" class="form-control" name="customerId"
                               value="<c:out value='${paramCustomerId}'/>" placeholder="e.g. CUS001">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label mb-1">Order Date</label>
                        <input type="date" class="form-control" name="orderDate"
                               value="<c:out value='${paramOrderDate}'/>">
                    </div>
                    <div class="col-md-2 d-flex align-items-end gap-2">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="bi bi-search"></i> Search
                        </button>
                        <a href="${pageContext.request.contextPath}/adminOrder" class="btn btn-outline-secondary w-100">Reset</a>
                    </div>
                </form>
                <!-- =============================================================== -->

                <c:choose>
                    <c:when test="${empty orders}">
                        <p class="text-muted">No orders found.</p>
                    </c:when>
                    <c:otherwise>
                        <table class="table table-bordered align-middle shadow-sm bg-white">
                            <thead class="table-light text-center">
                            <tr class="align-middle">
                                <th>Order ID</th>
                                <th>Order Date</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Payment</th>
                                <th>Customer</th>
                                <th>Phone</th>
                                <th>Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="o" items="${orders}" varStatus="loop">
                                <tr>
                                    <td class="text-muted">${o.orderID}</td>
                                    <td><fmt:formatDate value="${o.createdAt}" pattern="dd-MM-yyyy HH:mm" /></td>
                                    <td class="fw-bold text-danger">
                                        <fmt:formatNumber value="${o.totalPrice}" groupingUsed="true" minFractionDigits="0" maxFractionDigits="0" /> ₫
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${o.status eq 'waiting'}"><span class="badge rounded-pill bg-warning text-dark px-3">Waiting</span></c:when>
                                            <c:when test="${o.status eq 'confirming'}"><span class="badge rounded-pill bg-secondary px-3">Confirming</span></c:when>
                                            <c:when test="${o.status eq 'shipping'}"><span class="badge rounded-pill bg-primary px-3">Shipping</span></c:when>
                                            <c:when test="${o.status eq 'completed'}"><span class="badge rounded-pill bg-success px-3">Completed</span></c:when>
                                            <c:when test="${o.status eq 'cancelled'}"><span class="badge rounded-pill bg-danger px-3">Cancelled</span></c:when>
                                            <c:otherwise><span class="badge rounded-pill bg-dark px-3">${o.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${o.paymentMethod eq 'cash'}"><span class="badge bg-secondary px-3">Cash</span></c:when>
                                            <c:when test="${o.paymentMethod eq 'bank transfer'}"><span class="badge bg-info text-dark px-3">Bank Transfer</span></c:when>
                                            <c:otherwise><span class="badge bg-light text-dark px-3">${o.paymentMethod}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${o.customerID}</td>
                                    <td>${o.phone}</td>
                                    <td>
                                        <div class="d-flex gap-2 justify-content-center">
                                            <a href="adminOrderDetail?orderId=${o.orderID}" class="btn btn-sm btn-outline-primary" title="View">
                                                <i class="bi bi-eye"></i>
                                            </a>
                                            <c:if test="${o.status ne 'completed' && o.status ne 'cancelled'}">
                                                <a href="#" class="btn btn-sm btn-outline-warning btn-update-status"
                                                   data-order-id="${o.orderID}" data-current-status="${o.status}" title="Update">
                                                    <i class="bi bi-pencil-square"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>

                        <!-- =================== Pagination giữ nguyên filter =================== -->
                        <nav class="my-4 d-flex justify-content-center">
                            <ul class="pagination shadow-sm">

                                <c:url var="firstUrl" value="adminOrder">
                                    <c:param name="page" value="1"/>
                                    <c:if test="${not empty paramOrderId}"><c:param name="orderId" value="${paramOrderId}"/></c:if>
                                    <c:if test="${not empty paramCustomerId}"><c:param name="customerId" value="${paramCustomerId}"/></c:if>
                                    <c:if test="${not empty paramOrderDate}"><c:param name="orderDate" value="${paramOrderDate}"/></c:if>
                                </c:url>
                                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="${firstUrl}">«</a>
                                </li>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <c:url var="pageUrl" value="adminOrder">
                                        <c:param name="page" value="${i}"/>
                                        <c:if test="${not empty paramOrderId}"><c:param name="orderId" value="${paramOrderId}"/></c:if>
                                        <c:if test="${not empty paramCustomerId}"><c:param name="customerId" value="${paramCustomerId}"/></c:if>
                                        <c:if test="${not empty paramOrderDate}"><c:param name="orderDate" value="${paramOrderDate}"/></c:if>
                                    </c:url>
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="${pageUrl}">${i}</a>
                                    </li>
                                </c:forEach>

                                <c:url var="lastUrl" value="adminOrder">
                                    <c:param name="page" value="${totalPages}"/>
                                    <c:if test="${not empty paramOrderId}"><c:param name="orderId" value="${paramOrderId}"/></c:if>
                                    <c:if test="${not empty paramCustomerId}"><c:param name="customerId" value="${paramCustomerId}"/></c:if>
                                    <c:if test="${not empty paramOrderDate}"><c:param name="orderDate" value="${paramOrderDate}"/></c:if>
                                </c:url>
                                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="${lastUrl}">»</a>
                                </li>
                            </ul>
                        </nav>
                        <!-- ==================================================================== -->

                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</div>

<!-- Update Modal -->
<div class="modal fade" id="updateStatusModal" tabindex="-1" aria-labelledby="updateStatusLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <form action="adminOrder" method="post">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Update Order Status</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="orderId" id="modalOrderId" />
                    <div class="mb-3">
                        <label for="statusSelect" class="form-label">Select New Status:</label>
                        <select class="form-select status-select" name="status" id="statusSelect" required></select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Update</button>
                </div>
            </div>
        </form>
    </div>
</div>


<script>
    document.addEventListener('DOMContentLoaded', function () {
        const updateButtons = document.querySelectorAll('.btn-update-status');
        const modalOrderIdInput = document.getElementById('modalOrderId');
        const statusSelect = document.getElementById('statusSelect');
        const updateStatusModal = new bootstrap.Modal(document.getElementById('updateStatusModal'));

        const nextOptions = {
            'waiting': ['confirming', 'cancelled'],
            'confirming': ['shipping', 'cancelled'],
            'shipping': ['completed']
        };

        updateButtons.forEach(btn => {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                const orderId = this.getAttribute('data-order-id');
                const current = this.getAttribute('data-current-status');
                modalOrderIdInput.value = orderId;

                // Build options theo luồng hợp lệ
                statusSelect.innerHTML = '';
                (nextOptions[current] || []).forEach(s => {
                    const opt = document.createElement('option');
                    opt.value = s;
                    opt.textContent = s.charAt(0).toUpperCase() + s.slice(1);
                    statusSelect.appendChild(opt);
                });

                updateStatusModal.show();
            });
        });
    });
</script>
</body>
</html>
