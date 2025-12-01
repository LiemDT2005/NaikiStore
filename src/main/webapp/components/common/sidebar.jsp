<%-- 
    Document   : dashboard
    Created on : Oct 11, 2025, 9:09:01 AM
    Author     : PhucTDMCE190744
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@page import="models.Staff"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    Staff staff = (Staff) session.getAttribute("staff");

    if (staff == null) {
        response.sendRedirect("/NaikiStore/login");
    }

    request.setAttribute("staff", staff);
%>


<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/manage.css">

<!-- Sidebar -->
<div class="sidebar" id="sidebar" >
    <h4 class="text-white mb-4">Naiki Admin</h4>

    <c:if test="${staff.role == 'ADMIN'}">
        <a href="${pageContext.request.contextPath}/dashboard">
            <i class="bi-graph-up"></i> Dashboard
        </a>
    </c:if>
    <a href="${pageContext.request.contextPath}/manager/product"><i class="bi bi-box"></i> Products Management</a>

    <a href="${pageContext.request.contextPath}/manager/inventory"><i class="bi bi-card-checklist"></i> Inventory Management</a>

    <a href="${pageContext.request.contextPath}/adminOrder">
        <i class="bi bi-cart-check"></i> Orders Management
    </a>

    <a href="${pageContext.request.contextPath}/managevouchers">
        <i class="bi bi-ticket-detailed"></i> Voucher Management
    </a>

    <a href="${pageContext.request.contextPath}/manager/category"><i class="bi bi-arrow-counterclockwise"></i> Category Management</a>

    <a href="${pageContext.request.contextPath}/customers">
        <i class="bi bi-people-fill"></i> Customers Management
    </a>
    <c:if test="${staff.role == 'ADMIN'}">
        <a href="${pageContext.request.contextPath}/staff">
            <i class="bi bi-person-gear"></i> Staffs Management
        </a>
    </c:if>

</div>

<!-- Main Content -->
<div class="main-content dashboard-header mb-5" id="mainContent">
    <div class="d-flex justify-content-between align-items-center">
        <div class="dashboard-left-layout d-flex justify-content-between align-items-center">
            <button class="btn btn-dark ms-4 me-4" id="toggleSidebar">
                <i class="bi bi-list"></i>
            </button>
            <a href="${pageContext.request.contextPath}/dashboard" class="d-flex align-items-center">
                <img src="${pageContext.request.contextPath}/assets/img/HeaderLogo.png" alt="Logo"
                     style="height: 120px;">
            </a>
        </div>

        <div class="dashboard-right-layout">
            <c:choose>
                <c:when test="${staff != null}">
                    <div class="dropdown">
                        <a class="d-flex align-items-center text-dark text-decoration-none dropdown-toggle"
                           href="#" role="button" id="userDropdown" data-bs-toggle="dropdown" aria-expanded="false">

                            <c:choose>
                                <c:when test="${not empty staff.avatar and fn:startsWith(staff.avatar, 'http')}">
                                    <!-- Avatar là link từ Google -->
                                    <img src="${staff.avatar}" alt="Avatar" width="60" height="60"
                                         class="rounded-circle me-2" style="object-fit: cover;">
                                </c:when>
                                <c:when test="${not empty staff.avatar}">
                                    <!-- Avatar nội bộ -->
                                    <img src="${pageContext.request.contextPath}/assets/img/${staff.avatar}"
                                         alt="Avatar" width="60" height="60"
                                         class="rounded-circle me-2" style="object-fit: cover;">
                                </c:when>
                                <c:otherwise>
                                    <!-- Default avatar if none exists -->
                                    <div class="rounded-circle me-2 bg-secondary d-inline-flex align-items-center justify-content-center text-white" 
                                         style="width: 60px; height: 60px;">
                                        <i class="bi bi-person-fill fs-3"></i>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            <span>Hi, <%= staff.getStaffName()%></span>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end shadow-sm mt-2" aria-labelledby="userDropdown">
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/profilemanager">
                                    <i class="bi bi-person-circle me-2"></i> Profile
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/profilemanager?view=changepassword">
                                    <i class="bi bi-shield-lock me-2"></i> Security Settings
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/logout">
                                    <i class="bi bi-door-open me-2"></i> Log out
                                </a>
                            </li>
                        </ul>
                    </div>
                </c:when>

                <c:otherwise>
                    <a>Please login soon</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%--        <!-- Scripts -->--%>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.getElementById("toggleSidebar").addEventListener("click", function () {
        const sidebar = document.getElementById("sidebar");
        const mainContent = document.getElementById("mainContent");
        const contentArea = document.getElementById("content-area");
        sidebar.classList.toggle("collapsed");
        mainContent.classList.toggle("full-width");
        if (contentArea)
            contentArea.classList.toggle("full-width");
    });
</script>

<script>
    // Robust dropdown toggle: works with Bootstrap if available, otherwise manual fallback
    document.addEventListener('load', function () {
        const toggle = document.getElementById('userDropdown');
        if (!toggle)
            return;
        const menu = toggle.querySelector('.dropdown-menu');
        if (!menu)
            return;

        let bsDropdown = null;
        if (window.bootstrap && window.bootstrap.Dropdown) {
            try {
                bsDropdown = window.bootstrap.Dropdown.getOrCreateInstance(toggle);
            } catch (e) {
                bsDropdown = null;
            }
        }

        toggle.addEventListener('click', function (e) {
            e.preventDefault();
            e.stopPropagation();
            if (bsDropdown) {
                bsDropdown.toggle();
            } else {
                const shown = menu.classList.contains('show');
                if (shown) {
                    menu.classList.remove('show');
                    menu.style.display = '';
                    toggle.setAttribute('aria-expanded', 'false');
                    console.log(123);

                } else {
                    menu.classList.add('show');
                    menu.style.display = 'block';
                    toggle.setAttribute('aria-expanded', 'true');
                }

                console.log(123);
            }
        });

        // Close fallback dropdown when clicking outside
        document.addEventListener('click', function (e) {
            if (!bsDropdown && menu.classList.contains('show')) {
                if (!toggle.contains(e.target) && !menu.contains(e.target)) {
                    menu.classList.remove('show');
                    menu.style.display = '';
                    toggle.setAttribute('aria-expanded', 'false');
                }
            }
        });
    });
</script>
<%@include file="/components/message/toastMessage.jsp" %>

