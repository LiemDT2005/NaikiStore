<%-- 
    Document   : editStaff
    Created on : 9 Nov 2025, 03:46:27
    Author     : Do Ho Gia Huy - CE191293
--%>

<%-- 
    Document   : editStaff
    Created on : 9 Nov 2025
    Author     : Do Ho Gia Huy - CE191293
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");
%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Staff</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/bootstrap.min.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manage.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .page-title { font-weight: 600; font-size: 24px; margin: 20px 0; }
        .form-section {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .required-field::after {
            content: " *";
            color: red;
        }
        .staff-info-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 8px 8px 0 0;
            margin: -30px -30px 20px -30px;
        }
    </style>
</head>
<body>
<jsp:include page="/components/common/sidebar.jsp"/>

<div id="content-area" class="main-content">
    <div class="container mt-4 mb-5">

        <%-- Page Header --%>
        <div class="d-flex align-items-center justify-content-between mb-4">
            <div class="page-title">
                <i class="bi bi-pencil-square me-2"></i>Edit Staff
            </div>
        </div>

        <%-- Edit Staff Form --%>
        <div class="form-section">
            <%-- Staff Info Header --%>
            <div class="staff-info-header">
                <h5 class="mb-1">
                    <i class="bi bi-person-circle me-2"></i>${fn:escapeXml(staff.staffName)}
                </h5>
                <small>Staff ID: ${fn:escapeXml(staffToEdit.staffID)}</small>
                <div class="mt-2">
                    <small>Hire Date: 
                        <c:choose>
                            <c:when test="${not empty staffToEdit.hireDate}">
                                <fmt:formatDate value="${staffToEdit.hireDate}" pattern="dd/MM/yyyy"/>
                            </c:when>
                            <c:otherwise>N/A</c:otherwise>
                        </c:choose>
                    </small>
                </div>
            </div>

            <form method="post" action="${pageContext.request.contextPath}/staff" id="editStaffForm">
                <input type="hidden" name="action" value="update"/>
                <input type="hidden" name="staffId" value="${staffToEdit.staffID}"/>

                <div class="row g-3">
                    <%-- Staff Name --%>
                    <div class="col-md-6">
                        <label for="name" class="form-label required-field">Staff Name</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                            <input type="text" class="form-control" id="name" name="name" 
                                   value="${fn:escapeXml(staffToEdit.staffName)}" 
                                   placeholder="Enter full name" required maxlength="100"/>
                        </div>
                    </div>

                    <%-- Email --%>
                    <div class="col-md-6">
                        <label for="email" class="form-label required-field">Email</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                            <input type="email" class="form-control" id="email" name="email" 
                                   value="${fn:escapeXml(staffToEdit.email)}" 
                                   placeholder="example@email.com" required maxlength="100"/>
                        </div>
                    </div>

                    <%-- Phone --%>
                    <div class="col-md-6">
                        <label for="phone" class="form-label">Phone</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-telephone"></i></span>
                            <input type="tel" class="form-control" id="phone" name="phone" 
                                   value="${fn:escapeXml(staffToEdit.phone)}" 
                                   placeholder="0123456789" pattern="[0-9]{10,11}" maxlength="11"/>
                        </div>
                        <small class="text-muted">10-11 digits</small>
                    </div>

                    <%-- Citizen ID --%>
                    <div class="col-md-6">
                        <label for="citizenID" class="form-label required-field">Citizen ID</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-card-text"></i></span>
                            <input type="text" class="form-control" id="citizenID" name="citizenID" 
                                   value="${fn:escapeXml(staffToEdit.citizenID)}" 
                                   placeholder="Enter citizen ID" required maxlength="20"/>
                        </div>
                    </div>

                    <%-- Gender --%>
                    <div class="col-md-4">
                        <label for="gender" class="form-label">Gender</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-gender-ambiguous"></i></span>
                            <select class="form-select" id="gender" name="gender">
                                <option value="">Select Gender</option>
                                <option value="MALE" ${staffToEdit.gender eq 'MALE' ? 'selected' : ''}>Male</option>
                                <option value="FEMALE" ${staffToEdit.gender eq 'FEMALE' ? 'selected' : ''}>Female</option>
                                <option value="OTHER" ${staffToEdit.gender eq 'OTHER' ? 'selected' : ''}>Other</option>
                            </select>
                        </div>
                    </div>

                    <%-- Role --%>
                    <div class="col-md-4">
                        <label for="role" class="form-label required-field">Role</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-shield-check"></i></span>
                            <select class="form-select" id="role" name="role" required>
                                <option value="">Select Role</option>
                                <option value="STAFF" ${staffToEdit.role == 'STAFF' ? 'selected' : ''}>Staff</option>
                                <option value="ADMIN" ${staffToEdit.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
                            </select>
                        </div>
                    </div>

                    <%-- Status --%>
                    <div class="col-md-4">
                        <label for="status" class="form-label required-field">Status</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-check-circle"></i></span>
                            <select class="form-select" id="status" name="status" required>
                                <option value="ACTIVE" ${staffToEdit.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                                <option value="BANNED" ${staffToEdit.status == 'BANNED' ? 'selected' : ''}>Banned</option>
                            </select>
                        </div>
                    </div>

                    <%-- Address --%>
                    <div class="col-12">
                        <label for="address" class="form-label">Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-geo-alt"></i></span>
                            <textarea class="form-control" id="address" name="address" rows="3" 
                                      placeholder="Enter full address" maxlength="500">${fn:escapeXml(staffToEdit.address)}</textarea>
                        </div>
                    </div>
                </div>

                <%-- Form Actions --%>
                <div class="d-flex justify-content-end gap-2 mt-4">
                    <a href="${pageContext.request.contextPath}/staff" class="btn btn-secondary">
                        <i class="bi bi-x-circle me-2"></i>Cancel
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save me-2"></i>Save Changes
                    </button>
                </div>
            </form>
        </div>

    </div>
</div>

<script src="${pageContext.request.contextPath}/scripts/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        // Form validation
        const form = document.getElementById('editStaffForm');
        if (form) {
            form.addEventListener('submit', function(e) {
                const phone = document.getElementById('phone').value;
                if (phone && !/^[0-9]{10,11}$/.test(phone)) {
                    e.preventDefault();
                    alert('Phone number must be 10-11 digits');
                    return false;
                }
            });
        }
        
        // Trim input values on submit
        if (form) {
            form.addEventListener('submit', function() {
                const inputs = form.querySelectorAll('input[type="text"], input[type="email"], textarea');
                inputs.forEach(input => {
                    if (!input.disabled) {
                        input.value = input.value.trim();
                    }
                });
            });
        }
    });
</script>

<%@ include file="/components/message/popup.jsp" %>

</body>
</html>
