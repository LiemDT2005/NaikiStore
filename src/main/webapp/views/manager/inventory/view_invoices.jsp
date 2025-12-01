<%-- 
    Document   : view_invoices
    Created on : Nov 11, 2025, 4:51:16 AM
    Author     : Truong Doan Minh Phuc - CE190744
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manager.css?v=<%= System.currentTimeMillis()%>">

        <title>Invoices Management</title>

        <style>
            body {
                background-color: #f9fafb;
            }
            .table th, .table td {
                vertical-align: middle;
            }
            .badge {
                font-size: .9rem;
            }
            .pagination .page-link {
                border: none;
                color: #0d6efd;
                font-weight: 500;
                padding: 8px 14px;
                border-radius: .5rem;
            }
            .pagination .page-item.active .page-link {
                background:#0d6efd;
                color:#fff;
                font-weight:700;
            }
            .pagination .page-item.disabled .page-link {
                color:#ccc;
                pointer-events:none;
            }
            .pagination .page-link:hover {
                background:#e9f3ff;
            }
            .widget-box {
                background:#fff;
                border-radius:12px;
                box-shadow:0 4px 12px rgba(0,0,0,.05);
                padding:24px;
            }
            .db-breadcrumb {
                margin-bottom: 16px;
            }
            .db-breadcrumb .breadcrumb-title {
                font-weight: 600;
            }
        </style>
    </head>
    <body>

        <div class="page-container p-3 d-flex flex-column ">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items d-flex flex-wrap justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1 class="mb-3">Invoices Management</h1>

                <form class="w-100 gap-2 d-flex justify-content-center align-items-end" 
                      action="${pageContext.request.contextPath}/manager/inventory" 
                      method="POST">
                    <div class="d-flex flex-column w-50">
                        <label class="" for="productName">Staff Name:</label>
                        <input name="productName" class="ps-3 py-2" placeholder="Search staff name..." />
                    </div>

                    <input name="type" class="hidden" value="search" />

                    <button type="submit" class="border border-0 bg-white"><i class="bi bi-search fs-2"></i></button>
                </form>

                <div class="w-100 d-flex justify-content-end">
                    <div class="mt-4 mb-2 me-3 d-flex">
                        <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/inventory">
                            Inventory Management
                        </a>
                    </div>

                    <div class="mt-4 mb-2 me-5 d-flex">
                        <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/inventory?type=add">
                            Add Invoices
                        </a>
                    </div>
                </div>

                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>Index</th>
                            <th>Staff Name</th>
                            <th>Supplier</th>
                            <th>Total Cost</th>
                            <th>Created At</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="tbody-list">
                        <c:set var="counter" value="1" />
                        <c:forEach var="entry" items="${list}">
                            <c:if test="${not empty entry.value}">
                                <c:forEach var="invoice" items="${entry.value}">
                                    <tr>
                                        <td>${counter}</td>
                                        <td>${entry.key.staffName}</td>
                                        <td>${invoice.supplier}</td>

                                        <td><fmt:formatNumber value="${invoice.totalCost}" type="number" groupingUsed="true"/></td>
                                        <td>${invoice.createdAt}</td>
                                        <td>${invoice.status}</td>

                                        <td>
                                            <a href="${pageContext.request.contextPath}/manager/inventory?type=view_invoice_details&importID=${invoice.importID}" class="btn btn-sm btn-outline-primary" title="View">
                                                <i class="bi bi-eye"></i>
                                            </a>

                                            <c:if test="${invoice.status ne 'completed' && invoice.status ne 'cancelled'}">
                                                <a href="#" class="btn btn-sm btn-outline-warning btn-update-status"
                                                   data-order-id="${invoice.importID}" data-current-status="${invoice.status}" title="Update">
                                                    <i class="bi bi-pencil-square"></i>
                                                </a>
                                            </c:if>
                                        </td>
                                    </tr>

                                    <c:set var="counter" value="${counter + 1}" />
                                </c:forEach>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>

                <!-- END BLOCK CODE -->

            </div>
        </div>

        <!-- Update Modal -->
        <div class="modal fade" id="updateStatusModal" tabindex="-1" aria-labelledby="updateStatusLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <form action="${pageContext.request.contextPath}/manager/inventory" method="POST">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">Update Order Status</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <input type="hidden" name="importID" id="modalOrderId" />
                            <div class="mb-3">
                                <label for="statusSelect" class="form-label">Select New Status:</label>
                                <select class="form-select status-select" name="status" id="statusSelect" required></select>

                                <input class="hidden" name="staffID" value="${staff.staffID}" />
                                <input class="hidden" name="type" value="set_status" />
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary">Update</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const updateButtons = document.querySelectorAll('.btn-update-status');
                const modalOrderIdInput = document.getElementById('modalOrderId');
                const statusSelect = document.getElementById('statusSelect');
                const updateStatusModal = new bootstrap.Modal(document.getElementById('updateStatusModal'));

                const nextOptions = {
                    'waiting': ['confirming', 'cancelled'],
                    'confirming': ['shipping', 'cancelled'],
                    'shipping': ['completed'],
                    'pending': ['completed', 'cancelled']
                };

                updateButtons.forEach(btn => {
                    btn.addEventListener('click', function (e) {
                        e.preventDefault();
                        const orderId = this.getAttribute('data-order-id');
                        const current = this.getAttribute('data-current-status');
                        modalOrderIdInput.value = orderId;

                        // Build options theo luồng hợp lệ
                        statusSelect.innerHTML = '';
                        (nextOptions[current] || []).forEach(s => {
                            const opt = document.createElement('option');
                            opt.value = s;
                            opt.textContent = s.charAt(0).toUpperCase() + s.slice(1);
                            statusSelect.appendChild(opt);
                        });

                        updateStatusModal.show();
                    });
                });
            });
        </script>

    </body>
</html>