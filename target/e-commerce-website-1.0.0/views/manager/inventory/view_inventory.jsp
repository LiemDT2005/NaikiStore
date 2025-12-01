<%-- 
    Document   : view_inventory
    Created on : Nov 3, 2025, 7:52:56 AM
    Author     : PhucTDMCE190744
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manager.css?v=<%= System.currentTimeMillis()%>">

        <title>Inventory Management</title>
    </head>
    <body>
        <div class="page-container p-3 d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items d-flex flex-wrap justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1 class="mb-3">Inventory Management</h1>

                <form class="w-100 gap-2 d-flex justify-content-center align-items-end" 
                      action="${pageContext.request.contextPath}/manager/inventory" 
                      method="POST">
                    <div class="d-flex flex-column w-25">
                        <label class="" for="productName">Product Name:</label>
                        <input name="productName" class="ps-3 py-2" placeholder="Search product name..." />
                    </div>

                    <div class="d-flex flex-column w-25">
                        <label class="" for="size">Size:</label>
                        <input name="productSize" class="ps-3 py-2" placeholder="Search product size..." />
                    </div>

                    <div class="d-flex flex-column w-25">
                        <label class="" for="productColor">Color:</label>
                        <input name="productColor" class="ps-3 py-2" placeholder="Search product color..." />
                    </div>

                    <input name="type" class="hidden" value="search" />

                    <button type="submit" class="border border-0 bg-white"><i class="bi bi-search fs-2"></i></button>
                </form>

                <div class="w-100 d-flex justify-content-end">
                    <c:if test="${staff.role == 'ADMIN'}">
                        <div class="mt-4 mb-2 me-3 d-flex">
                            <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/inventory?type=view_invoices">
                                View Invoices
                            </a>
                        </div>
                    </c:if>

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
                            <th>Name</th>
                            <th>Category Name</th>
                            <th>Size</th>
                            <th>Color</th>
                            <th>Quantity</th>
                        </tr>
                    </thead>
                    <tbody id="tbody-list">
                        <c:set var="counter" value="1" scope="page" />
                        <c:forEach var="entry" items="${list}">
                            <c:if test="${not empty entry.value}">
                                <c:forEach var="product" items="${entry.value}">
                                    <c:forEach var="variants" items="${product.productVariant}">
                                        <tr>
                                            <td>${counter}</td>
                                            <td>${product.productName}</td>
                                            <td>${entry.key.categoryName}</td>
                                            <td>${variants.size}</td>
                                            <td>${variants.color}</td>
                                            <td>${variants.quantity}</td>
                                        </tr>
                                        <c:set var="counter" value="${counter + 1}" scope="page" />
                                    </c:forEach>
                                </c:forEach>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>

                <!-- END BLOCK CODE -->

            </div>

        </div>

    </body>
</html>

