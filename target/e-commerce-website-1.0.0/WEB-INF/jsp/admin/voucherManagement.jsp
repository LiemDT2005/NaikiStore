<%--
    Document   : vouchermanagement
    Created on : 15 Oct 2025, 17:49:54
    Author     : Tran Gia Dat - CE190694
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Voucher Management</title>
    <!-- Core CSS -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/manage.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

    <style>
        body {
            background-color: #f9fafb;
        }
        .widget-box {
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            padding: 20px;
        }

        /* Toolbar Styles */
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .toolbar-filters {
            display: flex;
            gap: 12px;
            align-items: center;
        }
        .toolbar-filters input[type="text"],
        .toolbar-filters select {
            border: 1px solid #dfe3e8;
            border-radius: 8px;
            padding: 8px 12px;
            height: 40px;
            background-color: #fff;
        }
        .toolbar-filters input[type="text"] {
            min-width: 280px;
        }
        .btn {
            border-radius: 8px;
            font-weight: 500;
            padding: 8px 16px;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-primary {
            background-color: #435EBE; /* A nice blue */
            color: #fff;
        }
        .btn-primary:hover {
            background-color: #364b9a;
            color: #fff;
        }

        /* Table Styles */
        .custom-table {
            width: 100%;
            border-collapse: collapse;
        }
        .custom-table th, .custom-table td {
            padding: 16px 12px;
            border-bottom: 1px solid #e9ecef;
            text-align: left;
            vertical-align: middle;
        }
        .custom-table thead th {
            background-color: #f8f9fa;
            color: #6c757d;
            font-size: 13px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: .05em;
        }
        .custom-table tbody tr:hover {
            background-color: #f8f9fa;
        }

        /* Table Cell Content Styles */
        .voucher-code-tag {
            background-color: #e9ecef;
            color: #495057;
            padding: 4px 8px;
            border-radius: 6px;
            font-family: monospace;
            font-weight: 600;
        }
        .discount-info span {
            display: block;
        }
        .discount-info .max-amount {
            font-size: 0.85em;
            color: #6c757d;
        }
        .status-badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 12px;
        }
        .status-active {
            background-color: #e8f8f5;
            color: #1abc9c;
        }
        .status-inactive {
            background-color: #f4f6f7;
            color: #7f8c8d;
        }
        .action-buttons a {
            color: #6c757d;
            margin: 0 6px;
            font-size: 16px;
            text-decoration: none;
        }
        .action-buttons a:hover {
            color: #435EBE;
        }
        /* Added styles for inline delete form button */
        .action-buttons form { display: inline; }
        .action-buttons button { background: none; border: none; margin: 0 6px; font-size: 16px; color: #6c757d; padding: 0; }
        .action-buttons button:hover { color: #435EBE; }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }
        .empty-state i {
            font-size: 48px;
            color: #ced4da;
        }
        .empty-state p {
            margin-top: 16px;
            font-size: 18px;
            color: #6c757d;
        }
        /* Delete Modal */
        .modal-danger .modal-header {
            background:#dc3545;
            color:#fff;
        }
        .modal-danger .btn-danger {
            background:#dc3545;
            border:none;
        }
    </style>
</head>
<body class="ttr-opened-sidebar ttr-pinned-sidebar">

<jsp:include page="/components/common/sidebar.jsp"/>

<div id="content-area" class="main-content">
    <main class="ttr-wrapper">
        <div class="container-fluid">
            <div class="db-breadcrumb">
                <h4 class="breadcrumb-title">Voucher Management</h4>
            </div>

            <div class="widget-box">
                <!-- Added deletion error alerts -->
                <c:if test="${param.error == 'delete_failed'}">
                    <div class="alert alert-danger">Failed to delete voucher. It may not exist or is in use.</div>
                </c:if>
                <c:if test="${param.error == 'invalid_id'}">
                    <div class="alert alert-danger">Invalid voucher id supplied.</div>
                </c:if>
                <div class="toolbar">
                    <div class="toolbar-filters">
                        <form method="get" action="${pageContext.request.contextPath}/managevouchers" class="toolbar-filters">
                            <input type="text" name="keyword" placeholder="Search by name or code..." value="${fn:escapeXml(param.keyword)}"/>
                            <select name="status">
                                <option value="">All Status</option>
                                <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
                                <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                            </select>
                            <select name="sortBy">
                                <option value="newest" ${empty param.sortBy || param.sortBy == 'newest' ? 'selected' : ''}>Newest First</option>
                                <option value="oldest" ${param.sortBy == 'oldest' ? 'selected' : ''}>Oldest First</option>
                                <option value="expiry_asc" ${param.sortBy == 'expiry_asc' ? 'selected' : ''}>Expiry Date Asc</option>
                                <option value="expiry_desc" ${param.sortBy == 'expiry_desc' ? 'selected' : ''}>Expiry Date Desc</option>
                                <option value="start_asc" ${param.sortBy == 'start_asc' ? 'selected' : ''}>Start Date Asc</option>
                                <option value="start_desc" ${param.sortBy == 'start_desc' ? 'selected' : ''}>Start Date Desc</option>
                            </select>
                            <label for="pageSizeSelect" class="visually-hidden">Items per page</label>
                            <select id="pageSizeSelect" name="pageSize">
                                <option value="10" ${empty param.pageSize || param.pageSize == '10' ? 'selected' : ''}>10 / page</option>
                                <option value="20" ${param.pageSize == '20' ? 'selected' : ''}>20 / page</option>
                                <option value="50" ${param.pageSize == '50' ? 'selected' : ''}>50 / page</option>
                            </select>
                            <input type="hidden" name="page" value="1"/>
                            <button type="submit" class="btn btn-primary"><i class="fa fa-filter"></i> Filter</button>
                        </form>
                    </div>
                    <div class="toolbar-actions">
                        <a class="btn btn-primary" href="${pageContext.request.contextPath}/addvoucher"><i class="fa fa-plus"></i> Add New Voucher</a>
                    </div>
                </div>

                <div class="table-responsive">
                    <c:set var="pageSize" value="${empty param.pageSize or param.pageSize <= 0 ? 10 : param.pageSize}" />
                    <c:set var="total" value="${fn:length(voucherList)}" />
                    <c:set var="totalPages" value="${(total + pageSize - 1) / pageSize}" />
                    <c:set var="page" value="${empty param.page or param.page <= 0 ? 1 : param.page}" />
                    <c:if test="${totalPages > 0 and page > totalPages}">
                        <c:set var="page" value="${totalPages}" />
                    </c:if>
                    <c:set var="startIndex" value="${(page - 1) * pageSize}" />
                    <c:set var="endIndex" value="${startIndex + pageSize - 1}" />
                    <c:if test="${endIndex >= total}">
                        <c:set var="endIndex" value="${total - 1}" />
                    </c:if>

                    <table class="custom-table">
                        <thead>
                        <tr>
                            <th>Code</th>
                            <th>Name</th>
                            <th>Discount</th>
                            <th>Start Date</th>
                            <th>Expiry Date</th>
                            <th>Availability</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:if test="${total > 0}">
                            <c:forEach var="v" items="${voucherList}" begin="${startIndex}" end="${endIndex}">
                                <tr>
                                    <td><span class="voucher-code-tag">${v.code}</span></td>
                                    <td>${v.name}</td>
                                    <td>
                                        <div class="discount-info">
                                            <span class="percentage"><fmt:formatNumber value="${v.discountPercentage}" pattern="#0.##"/>%</span>
                                            <c:if test="${not empty v.maxReducing}">
                                                <span class="max-amount">Max <fmt:formatNumber value="${v.maxReducing}" pattern=",##0 'đ'"/></span>
                                            </c:if>
                                        </div>
                                    </td>
                                    <td><fmt:formatDate value="${v.startDate}" pattern="dd-MM-yyyy"/></td>
                                    <td><fmt:formatDate value="${v.expiryDate}" pattern="dd-MM-yyyy"/></td>
                                    <td>${empty v.usageCount ? 0 : v.usageCount} / ${v.quantity}</td>
                                    <td>
                                        <span class="status-badge ${v.active ? 'status-active' : 'status-inactive'}">${v.active ? 'Active' : 'Inactive'}</span>
                                    </td>
                                    <td class="action-buttons">
                                        <a title="View Details" href="${pageContext.request.contextPath}/managevoucherdetail?id=${v.voucherID}"><i class="fa fa-eye"></i></a>
                                        <a title="Edit" href="${pageContext.request.contextPath}/updatevoucher?id=${v.voucherID}"><i class="fa fa-pencil-alt"></i></a>
                                        <!-- Delete form enhanced with modal confirmation -->
                                        <form action="${pageContext.request.contextPath}/deletevoucher" method="post" class="delete-voucher-form" data-code="${fn:escapeXml(v.code)}" data-id="${v.voucherID}">
                                            <input type="hidden" name="voucherId" value="${v.voucherID}" />
                                            <button type="submit" title="Delete"><i class="fa fa-trash-alt"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:if>
                        </tbody>
                    </table>

                    <c:if test="${empty voucherList}">
                        <div class="empty-state">
                            <i class="fa fa-tags"></i>
                            <p>No vouchers found.</p>
                            <span>Try adjusting your filters or add a new voucher.</span>
                        </div>
                    </c:if>

                    <c:if test="${total > 0}">
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <div class="text-muted">
                                Showing ${startIndex + 1}–${endIndex + 1} of ${total}
                            </div>
                            <nav aria-label="Voucher pagination">
                                <ul class="pagination mb-0">
                                    <li class="page-item ${page <= 1 ? 'disabled' : ''}">
                                        <a class="page-link" href="${pageContext.request.contextPath}/managevouchers?keyword=${fn:escapeXml(param.keyword)}&status=${param.status}&sortBy=${param.sortBy}&page=${page - 1}&pageSize=${pageSize}">Previous</a>
                                    </li>

                                    <c:forEach var="p" begin="1" end="${totalPages}">
                                        <li class="page-item ${p == page ? 'active' : ''}">
                                            <a class="page-link" href="${pageContext.request.contextPath}/managevouchers?keyword=${fn:escapeXml(param.keyword)}&status=${param.status}&sortBy=${param.sortBy}&page=${p}&pageSize=${pageSize}">${p}</a>
                                        </li>
                                    </c:forEach>

                                    <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                                        <a class="page-link" href="${pageContext.request.contextPath}/managevouchers?keyword=${fn:escapeXml(param.keyword)}&status=${param.status}&sortBy=${param.sortBy}&page=${page + 1}&pageSize=${pageSize}">Next</a>
                                    </li>
                                </ul>
                            </nav>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </main>


</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade modal-danger" id="deleteVoucherModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fa fa-exclamation-triangle"></i> Confirm voucher deletion</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete the voucher? <strong id="deleteVoucherCode"></strong> No?</p>
                <p class="text-muted mb-0">This action cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteVoucher"><i class="fa fa-trash"></i> Delete</button>
            </div>
        </div>
    </div>
</div>

<%--<!-- Ensure Bootstrap JS is loaded -->--%>
<%--<script src="${pageContext.request.contextPath}/scripts/bootstrap.bundle.min.js"></script>--%>

<script>
// Robust delete confirmation modal with fallback
(function(){
    document.addEventListener('DOMContentLoaded', function(){
        var currentDeleteForm = null;
        var modalEl = document.getElementById('deleteVoucherModal');
        var codeSpan = document.getElementById('deleteVoucherCode');
        var confirmBtn = document.getElementById('confirmDeleteVoucher');
        var forms = document.querySelectorAll('.delete-voucher-form');

        if (!modalEl || !codeSpan || !confirmBtn) return;

        var bsModal = null;
        if (window.bootstrap && window.bootstrap.Modal) {
            try { bsModal = window.bootstrap.Modal.getOrCreateInstance(modalEl); } catch(e) { bsModal = null; }
        }

        forms.forEach(function(f){
            f.addEventListener('submit', function(e){
                e.preventDefault();
                currentDeleteForm = this;
                var code = this.getAttribute('data-code') || '';
                codeSpan.textContent = code;

                if (bsModal) {
                    bsModal.show();
                } else {
                    // Manual fallback: show modal
                    modalEl.classList.add('show');
                    modalEl.style.display = 'block';
                    modalEl.setAttribute('aria-modal', 'true');
                    modalEl.removeAttribute('aria-hidden');
                    // Add backdrop
                    var backdrop = document.createElement('div');
                    backdrop.className = 'modal-backdrop fade show';
                    backdrop.id = 'deleteVoucherBackdrop';
                    document.body.appendChild(backdrop);
                    document.body.classList.add('modal-open');
                }
            });
        });

        confirmBtn.addEventListener('click', function(){
            if (currentDeleteForm) {
                if (bsModal) {
                    bsModal.hide();
                } else {
                    // Manual hide
                    modalEl.classList.remove('show');
                    modalEl.style.display = 'none';
                    modalEl.setAttribute('aria-hidden', 'true');
                    modalEl.removeAttribute('aria-modal');
                    var backdrop = document.getElementById('deleteVoucherBackdrop');
                    if (backdrop) backdrop.remove();
                    document.body.classList.remove('modal-open');
                }
                // Small delay to allow modal close animation
                setTimeout(function(){ currentDeleteForm.submit(); }, 150);
            }
        });

        // Handle Cancel / Close buttons
        var closeBtns = modalEl.querySelectorAll('[data-bs-dismiss="modal"]');
        closeBtns.forEach(function(btn){
            btn.addEventListener('click', function(){
                if (bsModal) {
                    bsModal.hide();
                } else {
                    modalEl.classList.remove('show');
                    modalEl.style.display = 'none';
                    modalEl.setAttribute('aria-hidden', 'true');
                    modalEl.removeAttribute('aria-modal');
                    var backdrop = document.getElementById('deleteVoucherBackdrop');
                    if (backdrop) backdrop.remove();
                    document.body.classList.remove('modal-open');
                }
            });
        });

        // Close modal when clicking backdrop
        if (!bsModal) {
            modalEl.addEventListener('click', function(e){
                if (e.target === modalEl) {
                    modalEl.classList.remove('show');
                    modalEl.style.display = 'none';
                    modalEl.setAttribute('aria-hidden', 'true');
                    modalEl.removeAttribute('aria-modal');
                    var backdrop = document.getElementById('deleteVoucherBackdrop');
                    if (backdrop) backdrop.remove();
                    document.body.classList.remove('modal-open');
                }
            });
        }
    });
})();
</script>
</body>
</html>

