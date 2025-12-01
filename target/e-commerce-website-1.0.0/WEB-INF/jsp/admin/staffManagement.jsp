<%-- 
    Document   : staffManagement
    Created on : 8 Nov 2025, 18:20:09
    Author     : Do Ho Gia Huy - CE191293
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Staff Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/bootstrap.min.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manage.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .page-title { font-weight: 600; font-size: 24px; margin: 20px 0; }
        .avatar-img { width: 40px; height: 40px; object-fit: cover; border-radius: 50%; }
        .search-bar { max-width: 420px; }
        .filter-section {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<jsp:include page="/components/common/sidebar.jsp"/>

<div id="content-area" class="main-content">
    <div class="container mt-4 mb-5">

        <%-- Page Header with Title and Add Button --%>
        <div class="d-flex align-items-center justify-content-between mb-3">
            <div class="page-title">
                <i class="bi bi-people-fill me-2"></i>Staff Management
            </div>
            <a href="${pageContext.request.contextPath}/staff?view=add" class="btn btn-primary">
                <i class="bi bi-plus-circle me-2"></i>Add Staff
            </a>
        </div>

        <%-- Search and Filter Section --%>
        <div class="filter-section">
            <form method="get" action="${pageContext.request.contextPath}/staff" id="filterForm">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label for="keyword" class="form-label">Search</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-search"></i></span>
                            <input type="text" class="form-control" id="keyword" name="keyword" 
                                   placeholder="Search by name or email" 
                                   value="${fn:escapeXml(param.keyword)}"/>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <label for="roleFilter" class="form-label">Filter by Role</label>
                        <select class="form-select" id="roleFilter" name="role">
                            <option value="">All Roles</option>
                            <option value="ADMIN" ${param.role eq 'ADMIN' ? 'selected' : ''}>Admin</option>
                            <option value="STAFF" ${param.role eq 'STAFF' ? 'selected' : ''}>Staff</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label for="hireDateFrom" class="form-label">Hire Date From</label>
                        <input type="date" class="form-control" id="hireDateFrom" name="hireDateFrom" 
                               value="${fn:escapeXml(param.hireDateFrom)}"/>
                    </div>
                    <div class="col-md-2">
                        <label for="hireDateTo" class="form-label">Hire Date To</label>
                        <input type="date" class="form-control" id="hireDateTo" name="hireDateTo" 
                               value="${fn:escapeXml(param.hireDateTo)}"/>
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button class="btn btn-primary w-100 me-2" type="submit">
                            <i class="bi bi-funnel me-1"></i>Apply
                        </button>
                        <a href="${pageContext.request.contextPath}/staff" class="btn btn-secondary">
                            <i class="bi bi-x-circle"></i>
                        </a>
                    </div>
                </div>
            </form>
        </div>

        <%-- Staff Table --%>
        <div class="card">
            <div class="table-responsive">
                <table class="table table-striped table-hover mb-0">
                    <thead class="table-light">
                    <tr>
                        <th>Avatar</th>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Gender</th>
                        <th>Hire Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="staff" items="${staffList}">
                        <tr data-staff-name="${fn:escapeXml(staff.staffName)}">
                            <td>
                                <c:choose>
                                    <c:when test="${not empty staff.avatar}">
                                        <img class="avatar-img" src="${pageContext.request.contextPath}/assets/img/${staff.avatar}" alt="avatar"/>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="avatar-img bg-secondary d-inline-flex align-items-center justify-content-center text-white">
                                            ${fn:substring(staff.staffName, 0, 1)}
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${fn:escapeXml(staff.staffID)}</td>
                            <td>${fn:escapeXml(staff.staffName)}</td>
                            <td>${fn:escapeXml(staff.email)}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${staff.role == 'ADMIN'}">
                                        <span class="badge bg-danger">
                                            <i class="bi bi-shield-fill-check me-1"></i>Admin
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-info">
                                            <i class="bi bi-person-badge me-1"></i>Staff
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${staff.gender == 'MALE'}">
                                        <span>Male</span>
                                    </c:when>
                                    <c:when test="${staff.gender == 'FEMALE'}">
                                        <span>Female</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span>Other</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty staff.hireDate}">
                                        <fmt:formatDate value="${staff.hireDate}" pattern="dd/MM/yyyy"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">N/A</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${staff.status == 'ACTIVE'}">
                                        <span class="badge bg-success">Active</span>
                                    </c:when>
                                    <c:when test="${staff.status == 'BANNED'}">
                                        <span class="badge bg-danger">Banned</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">Unknown</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div class="btn-group" role="group">
                                    <a href="${pageContext.request.contextPath}/staff?view=detail&id=${staff.staffID}" 
                                       class="btn btn-sm btn-primary" title="Edit">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    
                                    <button type="button" 
                                            class="btn btn-sm btn-danger btn-delete-staff"
                                            data-staff-id="${staff.staffID}"
                                            data-staff-name="${fn:escapeXml(staff.staffName)}"
                                            title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty staffList}">
                        <tr>
                            <td colspan="9" class="text-center text-muted py-4">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                No staff found.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <%-- Pagination --%>
        <c:if test="${totalPages > 1}">
            <nav aria-label="Page navigation" class="mt-4">
                <ul class="pagination justify-content-center">
                    <%-- Previous Button --%>
                    <li class="page-item ${currentPage eq 1 ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/staff?page=${currentPage - 1}&size=${size}&keyword=${fn:escapeXml(param.keyword)}&role=${fn:escapeXml(param.role)}&hireDateFrom=${fn:escapeXml(param.hireDateFrom)}&hireDateTo=${fn:escapeXml(param.hireDateTo)}">
                            <i class="bi bi-chevron-left"></i> Previous
                        </a>
                    </li>
                    
                    <%-- Page Numbers --%>
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <c:choose>
                            <c:when test="${i eq currentPage}">
                                <li class="page-item active"><span class="page-link">${i}</span></li>
                            </c:when>
                            <c:when test="${i eq 1 or i eq totalPages or (i ge currentPage - 2 and i le currentPage + 2)}">
                                <li class="page-item">
                                    <a class="page-link" href="${pageContext.request.contextPath}/staff?page=${i}&size=${size}&keyword=${fn:escapeXml(param.keyword)}&role=${fn:escapeXml(param.role)}&hireDateFrom=${fn:escapeXml(param.hireDateFrom)}&hireDateTo=${fn:escapeXml(param.hireDateTo)}">
                                        ${i}
                                    </a>
                                </li>
                            </c:when>
                            <c:when test="${i eq currentPage - 3 or i eq currentPage + 3}">
                                <li class="page-item disabled"><span class="page-link">...</span></li>
                            </c:when>
                        </c:choose>
                    </c:forEach>
                    
                    <%-- Next Button --%>
                    <li class="page-item ${currentPage eq totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/staff?page=${currentPage + 1}&size=${size}&keyword=${fn:escapeXml(param.keyword)}&role=${fn:escapeXml(param.role)}&hireDateFrom=${fn:escapeXml(param.hireDateFrom)}&hireDateTo=${fn:escapeXml(param.hireDateTo)}">
                            Next <i class="bi bi-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </c:if>
    </div>

    <%-- Hidden Delete Form --%>
    <form method="post" action="${pageContext.request.contextPath}/staff" id="deleteForm" style="display: none;">
        <input type="hidden" name="action" value="delete"/>
        <input type="hidden" name="staffId" id="deleteStaffId"/>
    </form>

</div>


<script>
    document.addEventListener('DOMContentLoaded', function () {
        // Set max date for hireDateFrom and hireDateTo to today
        const today = new Date().toISOString().split('T')[0];
        const hireDateFrom = document.getElementById('hireDateFrom');
        const hireDateTo = document.getElementById('hireDateTo');
        
        if (hireDateFrom) {
            hireDateFrom.setAttribute('max', today);
        }
        
        if (hireDateTo) {
            hireDateTo.setAttribute('max', today);
        }
        
        // Validate date range on form submit
        const filterForm = document.getElementById('filterForm');
        if (filterForm) {
            filterForm.addEventListener('submit', function(e) {
                const dateFrom = hireDateFrom ? hireDateFrom.value : '';
                const dateTo = hireDateTo ? hireDateTo.value : '';
                
                if (dateFrom && dateTo && dateFrom > dateTo) {
                    e.preventDefault();
                    alert('Hire Date From cannot be later than Hire Date To');
                }
            });
        }
        
        // Handle delete button clicks
        const deleteButtons = document.querySelectorAll('.btn-delete-staff');
        deleteButtons.forEach(function(button) {
            button.addEventListener('click', function() {
                const staffId = this.getAttribute('data-staff-id');
                const staffName = this.getAttribute('data-staff-name') || 'Unknown';
                
                // Show popup with staff name
                showPopup(
                    'Confirm Delete Staff', 
                    'Are you sure you want to delete the staff account of ' + staffName + '? This action cannot be undone!', 
                    function(confirmed) {
                        if (confirmed) {
                            // Set staff ID and submit form
                            document.getElementById('deleteStaffId').value = staffId;
                            document.getElementById('deleteForm').submit();
                        }
                    }
                );
            });
        });
    });
</script>

<%@ include file="/components/message/popup.jsp" %>

</body>
</html>