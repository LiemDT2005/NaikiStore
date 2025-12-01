<%--
    Document   : myVouchers`
    Created on : 8 Oct 2025, 16:49:33
    Author     : Tran Gia Dat - CE190694
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Vouchers</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/bootstrap.min.css"/>
    <style>
        .page-title { font-weight: 600; font-size: 24px; margin: 20px 0; }
        .voucher-table th, .voucher-table td { vertical-align: middle; }
    </style>
</head>
<body>
<%@include file="/components/header/header.jsp" %>
<div class="container mt-4 mb-5">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div class="page-title mb-0">My Vouchers</div>
        <form method="get" action="${pageContext.request.contextPath}/myvouchers" class="d-flex align-items-center gap-2">
            <label for="mvPageSize" class="form-label mb-0 me-2">Items per page</label>
            <select id="mvPageSize" name="pageSize" class="form-select form-select-sm" style="width:auto;">
                <option value="10" ${pageSize == 10 ? 'selected' : ''}>10</option>
                <option value="20" ${pageSize == 20 ? 'selected' : ''}>20</option>
                <option value="50" ${pageSize == 50 ? 'selected' : ''}>50</option>
            </select>
            <input type="hidden" name="page" value="1"/>
            <button type="submit" class="btn btn-primary btn-sm ms-2">Apply</button>
        </form>
    </div>
    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped voucher-table mb-0">
                    <thead class="table-light">
                    <tr>
                        <th>Code</th>
                        <th>Description</th>
                        <th>Discount (%)</th>
                        <th>Max Discount</th>
                        <th>Min Order</th>
                        <th>Start Date</th>
                        <th>Expiry Date</th>
                        <th>Remaining</th>
                        <th></th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${total > 0}">
                            <c:forEach var="v" items="${voucherList}">
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="badge bg-primary">${v.code}</span>
                                            <button type="button" class="btn btn-sm btn-outline-secondary copy-voucher-btn" data-code="${v.code}" title="Copy">
                                                <i class="bi bi-clipboard"></i>
                                            </button>
                                        </div>
                                    </td>
                                    <td>${v.description}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${v.discountPercentage != null}">
                                                <fmt:formatNumber value="${v.discountPercentage}" maxFractionDigits="2"/>
                                            </c:when>
                                            <c:otherwise>0</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${v.maxReducing != null}">
                                                <fmt:formatNumber value="${v.maxReducing}" type="currency"/>
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${v.minOrderValue != null}">
                                                <fmt:formatNumber value="${v.minOrderValue}" type="currency"/>
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><fmt:formatDate value="${v.startDate}" pattern="yyyy-MM-dd"/></td>
                                    <td><fmt:formatDate value="${v.expiryDate}" pattern="yyyy-MM-dd"/></td>
                                    <td>${v.quantity}</td>
                                    <td>
                                        <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/voucherdetail?id=${v.voucherID}">Details</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="9" class="text-center text-muted">No vouchers available.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
            <c:if test="${total > 0}">
                <div class="d-flex justify-content-between align-items-center p-3">
                    <div class="text-muted">
                        Showing ${(startIndex + 1)}–${endIndex} of ${total}
                    </div>
                    <nav aria-label="My vouchers pagination">
                        <ul class="pagination mb-0">
                            <li class="page-item ${page <= 1 ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/myvouchers?page=${page - 1}&pageSize=${pageSize}">Previous</a>
                            </li>
                            <c:forEach var="p" begin="1" end="${totalPages}">
                                <li class="page-item ${p == page ? 'active' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/myvouchers?page=${p}&pageSize=${pageSize}">${p}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/myvouchers?page=${page + 1}&pageSize=${pageSize}">Next</a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </c:if>
        </div>
    </div>
</div>
<%@include file="/components/footer/footer.jsp" %>
<script>
// Copy voucher code buttons
(function() {
  document.addEventListener('DOMContentLoaded', function() {
    var btns = document.querySelectorAll('.copy-voucher-btn');
    btns.forEach(function(btn) {
      btn.addEventListener('click', function() {
        var code = btn.getAttribute('data-code');
        var original = btn.innerHTML;
        function onSuccess() {
          btn.innerHTML = '<i class="bi bi-check-lg text-success"></i>';
          btn.classList.remove('btn-outline-secondary');
          btn.classList.add('btn-outline-success');
          btn.disabled = true;
          setTimeout(function() {
            btn.innerHTML = original;
            btn.classList.remove('btn-outline-success');
            btn.classList.add('btn-outline-secondary');
            btn.disabled = false;
          }, 1500);
        }
        if (navigator.clipboard && window.isSecureContext) {
          navigator.clipboard.writeText(code).then(onSuccess).catch(function(err){
            console.warn('Clipboard API failed, fallback used', err);
            var ta = document.createElement('textarea');
            ta.value = code;
            ta.style.position = 'fixed';
            ta.style.left = '-9999px';
            document.body.appendChild(ta);
            ta.focus();
            ta.select();
            try { document.execCommand('copy'); onSuccess(); } catch(e) { console.error('Copy failed', e); }
            document.body.removeChild(ta);
          });
        } else {
          var ta = document.createElement('textarea');
          ta.value = code;
          ta.style.position = 'fixed';
          ta.style.left = '-9999px';
          document.body.appendChild(ta);
          ta.focus();
          ta.select();
          try { document.execCommand('copy'); onSuccess(); } catch(e) { console.error('Copy failed', e); }
          document.body.removeChild(ta);
        }
      });
    });
  });
})();
</script>
</body>
</html>