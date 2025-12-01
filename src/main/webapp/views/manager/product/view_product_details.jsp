<%-- 
    Document   : view_product_details
    Created on : Oct 25, 2025, 10:44:26 PM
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

        <title>Product Management - Details</title>
    </head>
    <body>
        <div class="page-container p-3 d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1 class="mb-3">Product Details</h1>

                <div class="w-100 me-5 d-flex justify-content-end align-items-center">
                    <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/product?type=add">Add Product</a>
                </div>

                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Description</th>
                            <th>Price</th>
                            <th>Category Name</th>
                            <th>Created At</th>
                            <th>Updated At</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="tbody-list">
                        <c:forEach var="entry" items="${list}">
                            <c:if test="${not empty entry.value}">
                                <c:forEach var="product" items="${entry.value}">
                                    <tr>
                                        <td>${product.productId}</td>
                                        <td>${product.productName}</td>
                                        <td>${product.description}</td>
                                        <td>${product.price}</td>
                                        <td>${entry.key.categoryName}</td>
                                        <td>${product.createdAt}</td>
                                        <td>${product.updatedAt}</td>

                                        <c:choose>
                                            <c:when test="${product.isActive == true}">
                                                <td>Active</td>
                                            </c:when>
                                            <c:otherwise>
                                                <td>Inactive</td>
                                            </c:otherwise>
                                        </c:choose>
                                    </tr>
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

