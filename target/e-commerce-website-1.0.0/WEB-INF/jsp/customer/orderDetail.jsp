<%-- 
    Document   : orderDetail
    Created on : Oct 30, 2025, 10:52:15 PM
    Author     : Dang Thanh Liem - CE190697
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@include file="/components/header/header.jsp" %>

<div class="container my-5">
    <!-- Message -->
    <c:if test="${not empty flashMessage}">
        <div class="alert alert-danger mb-3">${flashMessage}</div>
         <c:remove var="flashMessage" scope="session"/>
    </c:if>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success mb-3">${successMessage}</div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>

    <!-- ======= Header (no status badge) ======= -->
    <div class="d-flex justify-content-between align-items-center flex-wrap mb-4 border-bottom pb-3">
        <div>
            <h4 class="fw-bold mb-1">Order Detail</h4>
            <h5 class="fw-bold mb-1">#S-${order.orderID}</h5>
            <small class="text-muted">
                Order placed on <fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, HH:mm"/>
            </small>
        </div>

        <c:if test="${order.status eq 'waiting' or order.status eq 'confirming'}">
            <button class="btn btn-outline-danger btn-sm" data-bs-toggle="modal" data-bs-target="#cancelModal">
                <i class="bi bi-x-circle"></i> Cancel Order
            </button>
        </c:if>
    </div>
    <!-- ======= Order Progress (Final Clean Version – 7 states) ======= -->
    <div class="card shadow-sm mb-4 border-0">
        <div class="card-body">
            <h6 class="fw-semibold mb-1 text-center">Order Progress</h6>
            <div class="text-muted mb-4 small text-center">Current Order Status</div>

            <!-- data-status for JS -->
            <div class="order-progress" id="orderProgress" data-status="${order.status != null ? order.status : 'pending'}">

                <!-- PENDING -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-clock-history"></i></div>
                        <div class="op-title">Pending</div>
                        <div class="op-note">VNPay result pending</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- WAITING -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-hourglass-split"></i></div>
                        <div class="op-title">Waiting</div>
                        <div class="op-note">Waiting for staff approval</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- CONFIRMING -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-check2-circle"></i></div>
                        <div class="op-title">Confirming</div>
                        <div class="op-note">Verifying order details</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- SHIPPING -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-truck"></i></div>
                        <div class="op-title">Shipping</div>
                        <div class="op-note">In transit</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- COMPLETED -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-box-seam"></i></div>
                        <div class="op-title">Completed</div>
                        <div class="op-note">Delivered successfully</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- CANCELLED -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-x-circle"></i></div>
                        <div class="op-title">Cancelled</div>
                        <div class="op-note">Order cancelled</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

                <!-- FAILED -->
                <div class="op-card">
                    <div class="op-card__inner">
                        <div class="op-icon"><i class="bi bi-exclamation-octagon"></i></div>
                        <div class="op-title">Failed</div>
                        <div class="op-note">Payment failed</div>
                        <div class="op-bar"><div class="op-bar__fill"></div></div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- ======= Main Order Info (2 columns) ======= -->
    <div class="row g-4">
        <!-- Left Column: Product List -->
        <div class="col-lg-8">
            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <h6 class="fw-semibold mb-3">Products in Order</h6>
                    <div class="row fw-semibold text-muted fs-13 pb-2 border-bottom">
                        <div class="col-6">Item</div>
                        <div class="col-2 text-center">Quantity</div>
                        <div class="col-2 text-end">Price</div>
                        <div class="col-2 text-end">Amount</div>
                    </div>

                    <c:forEach var="d" items="${orderDetails}">
                        <div class="row align-items-center od-item">
                            <div class="col-6 d-flex align-items-center">
                                <img class="od-thumb me-3" src="${d.imageURL}" alt="${d.productName}">
                                <div>
                                    <div class="title">${d.productName}</div>
                                    <div class="meta">Size: ${d.size} • Color: ${d.color}</div>
                                </div>
                            </div>
                            <div class="col-2 text-center">${d.quantity}</div>
                            <div class="col-2 text-end">
                                <fmt:formatNumber value="${d.price}" type="number" groupingUsed="true"/> ₫
                            </div>
                            <div class="col-2 text-end fw-semibold">
                                <fmt:formatNumber value="${d.price * d.quantity}" type="number" groupingUsed="true"/> ₫

                                <!-- Nút Feedback chỉ hiện khi đơn đã completed -->
                                <c:if test="${order.status eq 'completed'}">
                                    <c:url var="feedbackUrl" value="/feedback">
                                        <c:param name="orderId" value="${order.orderID}" />
                                        <c:param name="productId" value="${d.productId}" />
                                        <c:param name="productVariantId" value="${d.productVariantId}" />
                                    </c:url>
                                    <!-- Chèn FBack ở đây nè -->
                                    <a href="${feedbackUrl}" class="btn btn-sm btn-outline-success mt-2">Feedback</a>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>

        </div>

        <!-- Right Column: Payment + Customer Info -->
        <div class="col-lg-4 sticky-col">
            <div class="card shadow-sm border-0 mb-3 od-summary">
                <div class="card-body">
                    <h6 class="fw-semibold mb-3">Payment Summary</h6>
                    <ul>
                        <li><span>Subtotal</span><span><fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/> ₫</span></li>
                        <hr>
                        <li class="fw-bold"><span>Total</span><span class="text-danger-strong">
                                <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/> ₫
                            </span></li>
                    </ul>
                </div>
            </div>

            <div class="card shadow-sm border-0 od-customer">
                <div class="card-body">
                    <h6 class="fw-semibold mb-3">Customer</h6>
                    <div class="label">Name</div><div class="value mb-2">${user.customerName}</div>
                    <div class="label">Email</div><div class="mb-2">${user.email}</div>
                    <hr>
                    <div class="label">Phone</div><div class="mb-2">${order.phone}</div>
                    <div class="label">Shipping Address</div>
                    <div class="mb-0">${order.address}</div>
                </div>
            </div>
        </div>

    </div>
</div>

<!-- ======= Cancel Modal ======= -->
<div class="modal fade" id="cancelModal" tabindex="-1" aria-labelledby="cancelModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/order" method="post">
                <input type="hidden" name="action" value="cancelOrder" />
                <div class="modal-header">
                    <h5 class="modal-title" id="cancelModalLabel">Confirm Cancellation</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to cancel this order?
                </div>
                <div class="modal-footer">
                    <input type="hidden" name="orderID" value="${order.orderID}"/>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                    <button type="submit" class="btn btn-danger">Yes, Cancel</button>
                </div>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/scripts/order-detail.js?v=<%= System.currentTimeMillis() %>"></script>
<%@include file="/components/footer/footer.jsp" %>
