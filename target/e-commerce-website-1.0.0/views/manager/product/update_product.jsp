<%-- 
    Document   : update_product
    Created on : Oct 25, 2025, 2:05:54 PM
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
        <title>Edit Product</title>
    </head>
    <body>
        <div class="page-container d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1>Edit Product</h1>

                <div id="error" class="text-danger"></div>
                
                <c:choose>
                    <c:when test="${status == true}">
                        <div class="text-success">
                            Edited product successfully!
                        </div>
                    </c:when>
                    <c:when test="${status == false}">
                        <div class="text-danger">
                            Edited product failed!
                        </div>
                    </c:when>
                </c:choose>

                <form class="w-50 d-flex flex-column" action="${pageContext.request.contextPath}/manager/product" method="POST">
                    <label class="mb-2" for="productName">Product Name</label>
                    <input id="productName" class="mb-4" type="text" name="productName" value="${product.productName}" required>

                    <label class="mb-2" for="productDescription">Product Description</label>
                    <textarea id="productDescription" class="mb-4" name="productDescription" value="${product.description}" required></textarea>

                    <label class="mb-2" for="price">Price</label>
                    <input id="price" class="mb-4" type="number" name="price" value="${product.price}" required>

                    <label class="mb-2" for="discountPercent">Discount Percent</label>
                    <input id="discountPercent" class="mb-4" type="number" name="discountPercent" value="${product.discountPercent}" required>

                    <label class="mb-2" for="categoryID">Category</label>
                    <select id="categoryID" class="mb-4" name="categoryID">
                        <c:forEach var="category" items="${categories}" >
                            <option value="${category.categoryID}">${category.categoryName}</option>
                        </c:forEach>
                    </select>

                    <label class="mb-2" for="isActive">Status</label>
                    <select id="isActive" class="mb-4" name="isActive">
                        <option value="active" selected>Active</option>
                        <option value="inactive">Inactive</option>
                    </select>

                    <input class="hidden" name="type" value="update" />
                    <input class="hidden" name="productID" value="${productID}" />


                    <button onclick="validation(event)" id="submit-btn" type="submit">Save</button>

                </form>

                <!-- END BLOCK CODE -->

            </div>
        </div>
        <script>
            const validation = (event) => {
                const price = document.getElementById("price").value;
                const discountPercent = document.getElementById("discountPercent").value;
                const submitBtn = document.getElementById("submit-btn");

                let errors = "";

                if (price < 1000) {
                    errors += "Price cannot be lower than 1.000 VNĐ <br/>";
                }
                
                if (discountPercent > 100) {
                    errors += "Discount Percent cannot be over 100 percent";
                }
                

                if (errors !== "") {
                    event.preventDefault();
                    document.getElementById("error").innerHTML = errors;
                }
            };
        </script>
    </body>
</html>
