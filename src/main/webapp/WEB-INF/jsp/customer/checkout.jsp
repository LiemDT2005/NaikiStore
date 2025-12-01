<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@include file="/components/header/header.jsp" %>

<style>
  :root{
    --card-radius: 14px;
    --card-shadow: 0 8px 24px rgba(33,37,41,.06);
    --soft-border:#e9ecef;
  }
  .checkout-container { margin-top: 32px; }
  .checkout-card{
    border: 1px solid var(--soft-border);
    border-radius: var(--card-radius);
    padding: 20px;
    background: #fff;
    box-shadow: var(--card-shadow);
  }
  .section-title{
    font-weight: 700;
    font-size: 18px;
    margin-bottom: 14px;
    display:flex;
    align-items:center;
    gap:8px;
  }
  .section-title .dot{
    width:8px;height:8px;border-radius:50%;background:#0d6efd;display:inline-block;
  }

  /* List sản phẩm */
  .product-list { display: grid; gap: 12px; }
  .product-item{
    border: 1px solid var(--soft-border);
    border-radius: 12px;
    padding: 12px 14px;
    transition: transform .12s ease, box-shadow .12s ease, border-color .12s ease;
    background:#fff;
  }
  .product-item:hover{
    transform: translateY(-1px);
    box-shadow: 0 6px 18px rgba(33,37,41,.07);
    border-color:#dee2e6;
  }
  .product-thumb{
    width:64px;height:64px;border-radius:10px;object-fit:cover;
    border:1px solid var(--soft-border);
  }
  .pname{ font-weight:600; }
  .pmeta{ font-size:12px; color:#6c757d; }
  .pprice{ font-weight:700; white-space:nowrap; color:#dc3545; }

  /* Summary sticky */
  @media (min-width: 992px){
    .summary-sticky { position: sticky; top: 88px; }
  }
  .summary-box{
    background:#f8f9fa;
    border:1px dashed #dee2e6;
    border-radius: 12px;
    padding: 16px;
  }
  .kv{ display:flex; justify-content:space-between; align-items:center; gap:10px; }
  .kv + .kv{ margin-top:10px; }
  .kv .label{ color:#6c757d; }
  .divider{ height:1px; background:var(--soft-border); margin:14px 0; }

  /* Form */
  .form-label{ font-weight:600; }
  .badge-mode{ font-weight:700; letter-spacing:.2px; }
  .muted-help{ font-size:12px; color:#6c757d; }

  /* Nút submit */
  .btn-lg{
    padding-top:12px; padding-bottom:12px;
    border-radius:12px;
    font-weight:700;
  }
</style>

<div class="container checkout-container">

  <!-- Mess -->
  <c:if test="${not empty sessionScope.flashMessage}">
    <div class="alert alert-danger mb-3">${sessionScope.flashMessage}</div>
    <c:remove var="flashMessage" scope="session"/>
  </c:if>

  <!-- Header -->
  <div class="d-flex align-items-center justify-content-between mb-3">
    <div class="d-flex align-items-center gap-2">
      <c:choose>
        <c:when test="${not empty onlyCartItemId}">
          <span class="badge bg-warning text-dark badge-mode">⚡ Buy Now</span>
        </c:when>
        <c:otherwise>
          <span class="badge bg-secondary badge-mode">🛒 Cart Checkout</span>
        </c:otherwise>
      </c:choose>
      <h3 class="fw-bold m-0">Checkout</h3>
    </div>
    <div class="text-muted small">
      <c:choose>
        <c:when test="${not empty onlyCartItemId}">1 item</c:when>
        <c:otherwise>${fn:length(cart)} item(s)</c:otherwise>
      </c:choose>
    </div>
  </div>

  <c:if test="${not empty error}">
    <div class="alert alert-danger mb-3">${error}</div>
  </c:if>

  <div class="row g-4">
    <!-- LEFT -->
    <div class="col-lg-7">
      <div class="checkout-card">
        <div class="section-title"><span class="dot"></span> Your Items</div>

        <div class="product-list">
          <c:forEach var="item" items="${cart}">
            <div class="product-item">
              <div class="d-flex align-items-center justify-content-between">
                <div class="d-flex align-items-center gap-3">
                  <img src="${item.imageURL}" alt="product" class="product-thumb">
                  <div>
                    <div class="pname">${item.productName}</div>
                    <div class="pmeta">Size: ${item.size} • Color: ${item.color} • Qty: ${item.quantity}</div>
                  </div>
                </div>
                <div class="pprice">
                  <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true"/> ₫
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
      </div>
    </div>

    <!-- RIGHT -->
    <div class="col-lg-5">
      <div class="summary-sticky">
        <form action="${pageContext.request.contextPath}/order" method="post"
              class="checkout-card" onsubmit="return lockSubmit(this);" autocomplete="off">

          <div class="section-title"><span class="dot" style="background:#20c997;"></span> Delivery Information</div>

          <!-- Hidden -->
          <c:if test="${not empty onlyCartItemId}">
            <input type="hidden" name="onlyCartItemId" value="${onlyCartItemId}"/>
          </c:if>
          <input type="hidden" name="action" value="checkout">

          <!-- Customer -->
          <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="fullname" class="form-control" required value="${user.customerName}" readonly>
          </div>

          <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text" name="phone" class="form-control" required value="${user.phone}" placeholder="VD: 09xxxxxxxx hoặc +84...">
            <div class="muted-help mt-1">Enter the correct Vietnamese phone number format.</div>
          </div>

          <div class="mb-3">
            <label class="form-label">Shipping Address</label>
            <textarea name="address" class="form-control" rows="2" required placeholder="House number, street, ward/commune, district, province/city">${user.address}</textarea>
          </div>

          <div class="mb-3">
            <label class="form-label">Voucher Code</label>
            <div class="input-group">
              <input type="text" name="voucher" class="form-control" value="${voucherCode}" placeholder="Enter discount code (if any) ">
            </div>
            <c:if test="${not empty voucherError}">
              <small class="text-danger">${voucherError}</small>
            </c:if>
          </div>

          <div class="mb-3">
            <label class="form-label">Payment Method</label>
            <select name="paymentMethod" class="form-select" required>
              <option value="cash" ${paymentMethod == 'cash' ? 'selected' : ''}>Cash on Delivery</option>
              <option value="vnpay" ${paymentMethod == 'vnpay' ? 'selected' : ''}>VNPay (Online Payment)</option>
            </select>
            <div class="muted-help mt-1">Choose your preferred payment method.</div>
          </div>

          <!-- Summary -->
          <div class="summary-box mt-3">
            <div class="kv">
              <span class="label">Subtotal</span>
              <strong>
                <c:set var="total" value="0"/>
                <c:forEach var="i" items="${cart}">
                  <c:set var="total" value="${total + i.subtotal}"/>
                </c:forEach>
                <fmt:formatNumber value="${total}" type="number" groupingUsed="true"/> ₫
              </strong>
            </div>

            <div class="divider"></div>

            <div class="kv">
              <span class="fw-bold">Total</span>
              <span class="text-danger fw-bold">
                <fmt:formatNumber value="${total}" type="number" groupingUsed="true"/> ₫
              </span>
            </div>
          </div>

          <div class="mt-3 d-grid">
            <button type="submit" class="btn ${not empty onlyCartItemId ? 'btn-warning' : 'btn-dark'} btn-lg">
  <i class="bi ${not empty onlyCartItemId ? 'bi-lightning-charge' : 'bi-bag-check'} me-1"></i>
  Place Order
</button>
          </div>

          <div class="text-center muted-help mt-2">
            By placing an order, you agree to our Terms & Policies.
          </div>
        </form>
      </div>
    </div>
  </div>
</div>


<%@ include file="/components/footer/footer.jsp" %>
