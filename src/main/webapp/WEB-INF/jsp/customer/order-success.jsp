<%-- 
    Document   : order-success
    Created on : Nov 8, 2025, 10:54:08 AM
    Author     : Dang Thanh Liem - CE190697
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@include file="/components/header/header.jsp" %>

<style>
.success-wrap{max-width:680px;margin:60px auto}
.success-card{background:#fff;border:1px solid #e9ecef;border-radius:14px;padding:28px}
.success-icon{font-size:3rem}
.summary{background:#f8f9fa;border-radius:12px;padding:16px}
.btns .btn{min-width:180px}
</style>

<div class="container success-wrap">
  <div class="success-card shadow-sm text-center">
    <div class="mb-3">
      <i class="bi bi-check-circle-fill text-success success-icon"></i>
    </div>
    <h3 class="fw-bold">Order successful!</h3>
    <p class="text-muted mb-4">
      Order ID:
      <span class="fw-semibold"><c:out value="${orderId}"/></span>
    </p>

    <c:if test="${not empty order}">
      <div class="summary text-start mx-auto mb-4" style="max-width:520px">
        <div class="d-flex justify-content-between">
          <span>Payment method</span>
          <span class="fw-semibold text-capitalize"><c:out value="${order.paymentMethod}"/></span>
        </div>
        <div class="d-flex justify-content-between">
          <span>Shipping address</span>
          <span class="fw-semibold text-end" style="max-width:300px;white-space:pre-wrap"><c:out value="${order.address}"/></span>
        </div>
        <div class="d-flex justify-content-between">
          <span>Total</span>
          <span class="fw-bold text-danger">
            <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/> ₫
          </span>
        </div>
      </div>
    </c:if>

    <div class="btns d-flex gap-3 justify-content-center">
      <a class="btn btn-dark btn-lg"
         href="${pageContext.request.contextPath}/product?view=list">
        Continue Shopping
      </a>
      <a class="btn btn-outline-secondary btn-lg"
         href="${pageContext.request.contextPath}/order">
        My Order
      </a>
    </div>
  </div>
</div>

</body>
</html>