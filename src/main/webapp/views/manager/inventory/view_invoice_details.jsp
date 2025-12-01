<%-- 
    Document   : view_invoice_details
    Created on : Nov 13, 2025, 8:42:11 PM
    Author     : Truong Doan Minh Phuc - CE190744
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

        <title>Invoice Details</title>
    </head>
    <body>
        <div class="page-container p-3 d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items d-flex flex-wrap justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1 class="mb-3">Invoice Details</h1>

                <div class="w-100 d-flex justify-content-end">
                    <div class="mt-4 mb-2 me-3 d-flex">
                        <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/inventory?type=view_invoices">
                            View Invoices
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
                            <th>Product Name</th>
                            <th>Size</th>
                            <th>Color</th>
                            <th>Quantity</th>
                            <th>Image</th>
                        </tr>
                    </thead>
                    <tbody id="tbody-list">
                        <c:set var="counter" value="1" scope="page" />
                        <c:forEach var="entry" items="${list}">
                            <c:if test="${not empty entry.value}">
                                <c:forEach var="variants" items="${entry.value}">
                                    <tr>
                                        <td>${counter}</td>
                                        <td>${entry.key.productName}</td>
                                        <td>${variants.size}</td>
                                        <td>${variants.color}</td>
                                        <td>${variants.quantity}</td>
                                        <td class="w-25">
                                            <img class="w-25" src="${variants.imageURL}" />
                                        </td>
                                    </tr>
                                    <c:set var="counter" value="${counter + 1}" scope="page" />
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
