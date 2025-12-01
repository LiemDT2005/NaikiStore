<%-- 
    Document   : addStaff
    Created on : 9 Nov 2025, 03:46:17
    Author     : Do Ho Gia Huy - CE191293
--%>

<%-- 
    Document   : editStaff
    Created on : 9 Nov 2025
    Author     : Do Ho Gia Huy - CE191293
--%>

<%-- 
    Document   : addStaff
    Created on : 9 Nov 2025
    Author     : Do Ho Gia Huy - CE191293
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Add Staff</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/bootstrap.min.css"/>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manage.css"/>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <style>
            .page-title {
                font-weight: 600;
                font-size: 24px;
                margin: 20px 0;
            }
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
        </style>
    </head>
    <body>
        <jsp:include page="/components/common/sidebar.jsp" />

        <div id="content-area" class="main-content">
            <div class="container mt-4 mb-5">

                <%-- Page Header --%>
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div class="page-title">
                        <i class="bi bi-person-plus-fill me-2"></i>Add New Staff
                    </div>
                </div>

                <%-- Add Staff Form --%>
                <div class="form-section">
                    <form method="post" action="${pageContext.request.contextPath}/staff" id="addStaffForm">
                        <input type="hidden" name="action" value="add"/>

                        <div class="row g-3">
                            <%-- Staff Name --%>
                            <div class="col-md-6">
                                <label for="name" class="form-label required-field">Staff Name</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-person"></i></span>
                                    <input type="text" class="form-control" id="name" name="name" 
                                           value="${sessionScope.enteredName}"
                                           placeholder="Enter full name" required maxlength="100"/>
                                </div>
                            </div>

                            <%-- Email --%>
                            <div class="col-md-6">
                                <label for="email" class="form-label required-field">Email</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                    <input type="email" class="form-control" id="email" name="email" 
                                           value="${sessionScope.enteredEmail}"
                                           placeholder="example@email.com" required maxlength="100"/>
                                </div>
                            </div>

                            <%-- Password --%>
                            <div class="col-md-6">
                                <label for="password" class="form-label required-field">Password</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                    <input type="password" class="form-control" id="password" name="password" 
                                           placeholder="Enter password" required minlength="6"/>
                                    <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                        <i class="bi bi-eye"></i>
                                    </button>
                                </div>
                            </div>

                            <%-- Phone --%>
                            <div class="col-md-6">
                                <label for="phone" class="form-label">Phone</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-telephone"></i></span>
                                    <input type="tel" class="form-control" id="phone" name="phone" 
                                           value="${sessionScope.enteredPhone}"
                                           placeholder="0123456789" pattern="[0-9]{10,11}" maxlength="11"/>
                                </div>
                            </div>

                            <%-- Citizen ID --%>
                            <div class="col-md-6">
                                <label for="citizenID" class="form-label required-field">Citizen ID</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-card-text"></i></span>
                                    <input type="text" class="form-control" id="citizenID" name="citizenID" 
                                           value="${sessionScope.enteredCitizenID}"
                                           placeholder="Enter citizen ID" required maxlength="20"/>
                                </div>
                            </div>

                            <%-- Gender --%>
                            <div class="col-md-6">
                                <label for="gender" class="form-label required-field">Gender</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-gender-ambiguous"></i></span>
                                    <select class="form-select" id="gender" name="gender" required>
                                        <option value="" ${empty sessionScope.enteredGender ? 'selected' : ''}>Select Gender</option>
                                        <option value="MALE" ${sessionScope.enteredGender == 'MALE' ? 'selected' : ''}>Male</option>
                                        <option value="FEMALE" ${sessionScope.enteredGender == 'FEMALE' ? 'selected' : ''}>Female</option>
                                        <option value="OTHER" ${sessionScope.enteredGender == 'OTHER' ? 'selected' : ''}>Other</option>
                                    </select>
                                </div>
                            </div>

                            <%-- Role --%>
                            <div class="col-md-6">
                                <label for="role" class="form-label required-field">Role</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-shield-check"></i></span>
                                    <select class="form-select" id="role" name="role" required>
                                        <option value="" ${empty sessionScope.enteredRole ? 'selected' : ''}>Select Role</option>
                                        <option value="STAFF" ${sessionScope.enteredRole == 'STAFF' ? 'selected' : ''}>Staff</option>
                                        <option value="ADMIN" ${sessionScope.enteredRole == 'ADMIN' ? 'selected' : ''}>Admin</option>
                                    </select>
                                </div>
                            </div>

                            <%-- Address --%>
                            <div class="col-12">
                                <label for="address" class="form-label">Address</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-geo-alt"></i></span>
                                    <textarea class="form-control" id="address" name="address" rows="3" 
                                              placeholder="Enter full address" maxlength="500">${sessionScope.enteredAddress}</textarea>
                                </div>
                            </div>
                        </div>

                        <%-- Form Actions --%>
                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="${pageContext.request.contextPath}/staff" class="btn btn-secondary">
                                <i class="bi bi-x-circle me-2"></i>Cancel
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-circle me-2"></i>Add Staff
                            </button>
                        </div>
                    </form>
                </div>

            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Toggle password visibility
                const togglePassword = document.getElementById('togglePassword');
                const passwordInput = document.getElementById('password');

                if (togglePassword && passwordInput) {
                    togglePassword.addEventListener('click', function () {
                        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                        passwordInput.setAttribute('type', type);

                        const icon = this.querySelector('i');
                        icon.classList.toggle('bi-eye');
                        icon.classList.toggle('bi-eye-slash');
                    });
                }

                // Form validation
                const form = document.getElementById('addStaffForm');
                if (form) {
                    form.addEventListener('submit', function (e) {
                        const phone = document.getElementById('phone').value;
                        if (phone && !/^[0-9]{10,11}$/.test(phone)) {
                            e.preventDefault();
                            alert('Phone number must be 10-11 digits');
                            return false;
                        }

                        const password = document.getElementById('password').value;
                        if (password.length < 6) {
                            e.preventDefault();
                            alert('Password must be at least 6 characters');
                            return false;
                        }
                    });
                }

                // Trim input values on submit
                form.addEventListener('submit', function () {
                    const inputs = form.querySelectorAll('input[type="text"], input[type="email"], textarea');
                    inputs.forEach(input => {
                        input.value = input.value.trim();
                    });
                });
            });
        </script>

        <%@ include file="/components/message/popup.jsp" %>

    </body>
</html>