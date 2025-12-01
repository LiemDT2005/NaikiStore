<%--
    Document   : customerManagement.jsp
    Created on : 17 Oct 2025, 11:43:23
    Author     : Tran Gia Dat - CE190694
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/bootstrap.min.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manage.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .page-title { font-weight: 600; font-size: 24px; margin: 20px 0; }
        .avatar-img { width: 40px; height: 40px; object-fit: cover; border-radius: 50%; }
        .search-bar { max-width: 420px; }
        .pagination-summary { font-size: .9rem; color: #6c757d; }
        .custom-confirm-overlay { position: fixed; inset: 0; background: rgba(0,0,0,.45); display: none; align-items: center; justify-content: center; z-index: 1050; }
        .custom-confirm-dialog { background: #fff; width: 420px; max-width: 92%; border-radius: 10px; box-shadow: 0 6px 28px -4px rgba(0,0,0,.3); overflow: hidden; font-size: 0.95rem; }
        .custom-confirm-header { display: flex; align-items: center; gap: .5rem; padding: .9rem 1.1rem; border-bottom: 1px solid #e6e6e6; font-weight: 600; }
        .custom-confirm-header.ban { background: #fff5f5; color: #c03225; }
        .custom-confirm-header.unban { background: #f3fff5; color: #1f7d35; }
        .custom-confirm-body { padding: 1rem 1.1rem; line-height: 1.35; }
        .custom-confirm-footer { display: flex; justify-content: flex-end; gap: .5rem; padding: .8rem 1.1rem; background: #fafafa; border-top: 1px solid #e6e6e6; }
        @keyframes scaleIn { from { transform: scale(.9); opacity: 0; } to { transform: scale(1); opacity: 1; } }
        .custom-confirm-dialog { animation: scaleIn .18s ease; }
        .no-select { user-select: none; }
    </style>
</head>
<body>
<jsp:include page="/components/common/sidebar.jsp"/>

<div id="content-area" class="main-content">
    <div class="container mt-4 mb-5">
        <%-- Tiêu đề + Tìm kiếm + Chọn kích thước trang --%>
        <div class="d-flex align-items-center justify-content-between mb-3 gap-2 flex-wrap">
            <div class="page-title">Customer Management</div>
            <div class="d-flex align-items-center gap-2">
                <c:url var="listUrl" value="/customers"/>
                <form class="d-flex search-bar" method="get" action="${listUrl}">
                    <input type="text" class="form-control me-2" name="keyword" placeholder="Search by name, email, phone, or account ID" aria-label="Search by name, email, phone, or account ID" value="${fn:escapeXml(param.keyword)}"/>
                    <input type="hidden" name="page" value="1"/>
                    <input type="hidden" name="size" value="${requestScope.size}"/>
                    <button class="btn btn-primary" type="submit">Search</button>
                </form>
                <form method="get" action="${listUrl}" class="ms-2">
                    <input type="hidden" name="keyword" value="${fn:escapeXml(param.keyword)}"/>
                    <input type="hidden" name="page" value="1"/>
                    <label class="visually-hidden" for="pageSizeSelect">Page size</label>
                    <select id="pageSizeSelect" class="form-select" style="width: 110px;" name="size" onchange="this.form.submit()">
                        <c:set var="_size" value="${requestScope.size}"/>
                        <option value="10" ${_size == 10 ? 'selected' : ''}>10 / page</option>
                        <option value="25" ${_size == 25 ? 'selected' : ''}>25 / page</option>
                        <option value="50" ${_size == 50 ? 'selected' : ''}>50 / page</option>
                        <option value="100" ${_size == 100 ? 'selected' : ''}>100 / page</option>
                    </select>
                </form>
            </div>
        </div>

        <%-- Bảng quản lý khách hàng --%>
        <div class="card">
            <div class="table-responsive">
                <table class="table table-striped table-hover mb-0">
                    <thead class="table-light">
                    <tr>
                        <th>Avatar</th>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Gender</th>
                        <th>Address</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="cst" items="${requestScope.customers}">
                        <tr data-customer-name="${fn:escapeXml(cst.customerName)}">
                            <td>
                                <c:choose>
                                    <c:when test="${not empty cst.avatar}">
                                        <img class="avatar-img" src="${cst.avatar}" alt="avatar"/>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="avatar-img bg-secondary d-inline-flex align-items-center justify-content-center text-white">${fn:substring(cst.customerName, 0, 1)}</div>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:url var="detailUrl" value="/customerdetail">
                                    <c:param name="id" value="${cst.customerId}"/>
                                </c:url>
                                <a href="${detailUrl}">${cst.customerId}</a>
                            </td>
                            <td>${cst.customerName}</td>
                            <td>${cst.email}</td>
                            <td>${cst.phone}</td>
                            <td>${cst.gender}</td>
                            <td>${cst.address}</td>
                            <td>
                                <c:choose>
                                    <%-- cst.status là Enum (ACTIVE/INACTIVE) --%>
                                    <c:when test="${cst.status eq 'ACTIVE'}"><span class="badge bg-success">Active</span></c:when>
                                    <c:when test="${cst.status eq 'BANNED'}"><span class="badge bg-danger">Banned</span></c:when>
                                    <c:otherwise><span class="badge bg-secondary">Unknown</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:url var="updateUrl" value="/updatecustomerstatus"/>
                                <form method="post" action="${updateUrl}" id="form-${cst.customerId}" class="d-inline">
                                    <input type="hidden" name="customerId" value="${cst.customerId}"/>
                                    <c:choose>
                                        <c:when test="${cst.status eq 'ACTIVE'}">
                                            <input type="hidden" name="newStatus" value="BANNED"/>
                                            <button type="button" class="btn btn-sm btn-danger"
                                                    data-confirm-action="Ban"
                                                    data-form-id="form-${cst.customerId}"
                                                    data-customer-name="${fn:escapeXml(cst.customerName)}">Ban</button>
                                        </c:when>
                                        <c:otherwise>
                                            <input type="hidden" name="newStatus" value="ACTIVE"/>
                                            <button type="button" class="btn btn-sm btn-success"
                                                    data-confirm-action="Unban"
                                                    data-form-id="form-${cst.customerId}"
                                                    data-customer-name="${fn:escapeXml(cst.customerName)}">
                                                Unban
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty requestScope.customers}">
                        <tr><td colspan="9" class="text-center text-muted">No customers found.</td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>

            <%-- Tóm tắt phân trang --%>
            <div class="d-flex align-items-center justify-content-between p-3 border-top flex-wrap gap-2">
                <div class="pagination-summary">
                    <c:choose>
                        <c:when test="${requestScope.total == 0}">Showing 0–0 of 0</c:when>
                        <c:otherwise>
                            <c:set var="_start" value="${(requestScope.page - 1) * requestScope.size + 1}"/>
                            <c:set var="_end" value="${requestScope.page * requestScope.size > requestScope.total ? requestScope.total : requestScope.page * requestScope.size}"/>
                            Showing ${_start}–${_end} of ${requestScope.total}
                        </c:otherwise>
                    </c:choose>
                </div>

                <%-- Phần phân trang --%>
                <c:if test="${requestScope.totalPages > 1}">
                    <c:set var="kw" value="${param.keyword}"/>
                    <c:set var="sp" value="${requestScope.page}"/>
                    <c:set var="tp" value="${requestScope.totalPages}"/>
                    <c:set var="sz" value="${requestScope.size}"/>
                    <c:set var="startPage" value="${sp - 2 > 1 ? sp - 2 : 1}"/>
                    <c:set var="endPage" value="${sp + 2 < tp ? sp + 2 : tp}"/>

                    <c:url var="firstUrl" value="/customers">
                        <c:param name="page" value="1"/>
                        <c:param name="size" value="${sz}"/>
                        <c:if test="${not empty kw}">
                            <c:param name="keyword" value="${kw}"/>
                        </c:if>
                    </c:url>
                    <c:url var="prevUrl" value="/customers">
                        <c:param name="page" value="${sp - 1}"/>
                        <c:param name="size" value="${sz}"/>
                        <c:if test="${not empty kw}">
                            <c:param name="keyword" value="${kw}"/>
                        </c:if>
                    </c:url>
                    <c:url var="nextUrl" value="/customers">
                        <c:param name="page" value="${sp + 1}"/>
                        <c:param name="size" value="${sz}"/>
                        <c:if test="${not empty kw}">
                            <c:param name="keyword" value="${kw}"/>
                        </c:if>
                    </c:url>
                    <c:url var="lastUrl" value="/customers">
                        <c:param name="page" value="${tp}"/>
                        <c:param name="size" value="${sz}"/>
                        <c:if test="${not empty kw}">
                            <c:param name="keyword" value="${kw}"/>
                        </c:if>
                    </c:url>

                    <nav aria-label="Pagination">
                        <ul class="pagination mb-0">
                            <li class="page-item ${sp == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="${firstUrl}" aria-label="First">
                                    <span aria-hidden="true">«</span>
                                </a>
                            </li>
                            <li class="page-item ${sp == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="${prevUrl}" aria-label="Previous">Prev</a>
                            </li>

                            <c:if test="${startPage > 1}">
                                <li class="page-item disabled"><span class="page-link">...</span></li>
                            </c:if>

                            <c:forEach var="i" begin="${startPage}" end="${endPage}">
                                <c:url var="pageUrl" value="/customers">
                                    <c:param name="page" value="${i}"/>
                                    <c:param name="size" value="${sz}"/>
                                    <c:if test="${not empty kw}">
                                        <c:param name="keyword" value="${kw}"/>
                                    </c:if>
                                </c:url>
                                <li class="page-item ${i == sp ? 'active' : ''}">
                                    <a class="page-link" href="${pageUrl}">${i}</a>
                                </li>
                            </c:forEach>

                            <c:if test="${endPage < tp}">
                                <li class="page-item disabled"><span class="page-link">...</span></li>
                            </c:if>

                            <li class="page-item ${sp == tp ? 'disabled' : ''}">
                                <a class="page-link" href="${nextUrl}" aria-label="Next">Next</a>
                            </li>
                            <li class="page-item ${sp == tp ? 'disabled' : ''}">
                                <a class="page-link" href="${lastUrl}" aria-label="Last">
                                    <span aria-hidden="true">»</span>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </div>
    </div>

    <%-- Modal xác nhận --%>
    <div class="custom-confirm-overlay" id="customerConfirmOverlay" role="dialog" aria-modal="true" aria-labelledby="customerConfirmTitleText" aria-describedby="customerConfirmMessage">
        <div class="custom-confirm-dialog" tabindex="-1">
            <div class="custom-confirm-header ban no-select" id="customerConfirmTitle">
                <span id="customerConfirmTitleText"></span>
            </div>
            <div class="custom-confirm-body" id="customerConfirmMessage"></div>
            <div class="custom-confirm-footer">
                <button type="button" class="btn btn-secondary" id="customerConfirmCancel">Cancel</button>
                <button type="button" class="btn" id="customerConfirmOk">Confirm</button>
            </div>
        </div>
    </div>

</div>

<%-- JavaScript: robust modal wiring with Bootstrap fallback --%>
<script>
(function() {
    const overlay = document.getElementById('customerConfirmOverlay');
    const titleSpan = document.getElementById('customerConfirmTitleText');
    const headerEl = document.getElementById('customerConfirmTitle');
    const msgEl = document.getElementById('customerConfirmMessage');
    const cancelBtn = document.getElementById('customerConfirmCancel');
    const okBtn = document.getElementById('customerConfirmOk');
    if (!overlay || !titleSpan || !headerEl || !msgEl || !cancelBtn || !okBtn) return;
    let formToSubmit = null; let lastFocused = null;
    function setMode(action){ const isBan = action==='Ban'; headerEl.classList.toggle('ban', isBan); headerEl.classList.toggle('unban', !isBan); okBtn.className='btn '+(isBan?'btn-danger':'btn-success'); okBtn.textContent=isBan?'Confirm ban':'Confirm unban'; titleSpan.innerHTML=(isBan?'<i class="bi bi-exclamation-triangle-fill me-2"></i>Confirm ban account':'<i class="bi bi-check-circle-fill me-2"></i>Confirm unban account'); }
    function showConfirm(action, customerName, formId){ formToSubmit=document.getElementById(formId); setMode(action); msgEl.innerHTML='Are you sure you want to '+(action==='Ban'?'ban':'unban')+' the account of customer <strong>'+ (customerName||'(unknown)') +'</strong>?'; lastFocused=document.activeElement; overlay.style.display='flex'; const dialog=overlay.querySelector('.custom-confirm-dialog'); if(dialog) dialog.focus(); trapFocus(dialog); }
    function hideConfirm(){ overlay.style.display='none'; formToSubmit=null; if(lastFocused && typeof lastFocused.focus==='function') lastFocused.focus(); }
    function trapFocus(container){ if(!container) return; const selectors='a[href], button:not([disabled]), textarea, input[type="text"], input[type="radio"], input[type="checkbox"], select'; const focusables=[...container.querySelectorAll(selectors)].filter(el=>el.offsetParent!==null); if(!focusables.length) return; let first=focusables[0], last=focusables[focusables.length-1]; container.addEventListener('keydown', e=>{ if(e.key!=='Tab') return; if(e.shiftKey && document.activeElement===first){ e.preventDefault(); last.focus(); } else if(!e.shiftKey && document.activeElement===last){ e.preventDefault(); first.focus(); } }); }
    document.addEventListener('click', e=>{ const btn=e.target.closest('button[data-confirm-action]'); if(!btn) return; const action=btn.getAttribute('data-confirm-action'); const formId=btn.getAttribute('data-form-id'); let customerName=(btn.getAttribute('data-customer-name')||'').trim(); if(!customerName){ const row=btn.closest('tr'); if(row) customerName=(row.dataset.customerName||'').trim(); if(!customerName && row){ const nameCell=row.querySelector('td:nth-child(3)'); if(nameCell) customerName=(nameCell.textContent||'').trim(); } } showConfirm(action, customerName, formId); });
    okBtn.addEventListener('click', ()=>{ if(formToSubmit) formToSubmit.submit(); hideConfirm(); });
    cancelBtn.addEventListener('click', hideConfirm);
})();
</script>

</body>
</html>
