<%-- 
    Document   : view_product
    Created on : Oct 19, 2025, 4:36:57 PM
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

        <title>Product Management</title>
    </head>
    <body>
        <script>

        </script>

        <div class="page-container p-3 d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1 class="mb-3">Product Management</h1>

                <form class="w-100 gap-2 d-flex justify-content-center align-items-center">
                    <input name="search" class="w-50 ps-3 py-2" placeholder="Search product name..." />
                    <button type="submit" class="border border-0 bg-white"><i class="bi bi-search fs-2"></i></button>
                </form>

                <div class="w-100 me-5 d-flex justify-content-end align-items-center">
                    <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/product?type=add">Add Product</a>
                </div>

                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>Index</th>
                            <th>Name</th>
                            <th>Description</th>
                            <th>Category Name</th>
                            <th>Size</th>
                            <th>Color</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="tbody-list">
                        <c:set var="counter" value="1" scope="page" />
                        <c:forEach var="entry" items="${list}">
                            <c:if test="${not empty entry.value}">
                                <c:forEach var="product" items="${entry.value}">
                                    <c:forEach var="variant" items="${product.productVariant}">
                                        <tr>
                                            <td>${counter}</td>
                                            <td>${product.productName}</td>
                                            <td>${product.description}</td>
                                            <td>${entry.key.categoryName}</td>
                                            <td>${variant.size}</td>
                                            <td>${variant.color}</td>
                                            <c:choose>
                                                <c:when test="${variant.isActive == true}">
                                                    <td>Active</td>
                                                </c:when>
                                                <c:otherwise>
                                                    <td>Inactive</td>
                                                </c:otherwise>
                                            </c:choose>

                                            <td class="d-flex gap-2">
                                                <a class="category-edit-link p-1 text-white bg-success" href="${pageContext.request.contextPath}/manager/product?type=detail&productID=${product.productId}&size=${variant.size}&color=${variant.color}">Details</a>
                                                <a class="category-edit-link p-1 text-white bg-warning" href="${pageContext.request.contextPath}/manager/product?type=update&productID=${product.productId}&size=${variant.size}&color=${variant.color}">Edit</a>
                                                <form action="${pageContext.request.contextPath}/manager/product" method="POST">
                                                    <input class="hidden" name="type" value="set_status" />
                                                    <input class="hidden" name="productID" value="${product.productId}" />
                                                    <input class="hidden" name="variantSize" value="${variant.size}" />
                                                    <input class="hidden" name="variantColor" value="${variant.color}" />
                                                    <input class="hidden" name="isActive" value="${variant.isActive}" />
                                                    <c:choose>
                                                        <c:when test="${variant.isActive == true}">
                                                            <button class="category-edit-link p-1 text-white bg-info" type="submit">Inactive</button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <button class="category-edit-link p-1 text-white bg-primary" type="submit">Active</button>
                                                        </c:otherwise>
                                                    </c:choose>

                                                </form>
                                            </td>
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
