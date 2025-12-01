<%-- 
    Document   : update_category
    Created on : Oct 18, 2025, 4:17:02 AM
    Author     : Truong Doan Minh Phuc - CE190744
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manager.css?v=<%= System.currentTimeMillis()%>">

        <title>Update Category</title>
    </head>
    <body>
        <div class="page-container d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items justify-content-center align-items-center" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1>Edit Category</h1>


                <form class="w-50 d-flex flex-column" action="${pageContext.request.contextPath}/manager/category" method="POST">
                    <label class="mb-2" for="categoryName">Category Name</label>
                    <input id="categoryName" class="mb-4" type="text" name="categoryName" value="${categoryName}" required>

                    <label class="mb-2" for="categoryDescription">Category Description</label>
                    <textarea id="categoryDescription" class="mb-4" name="categoryDescription" value="" required></textarea>

                    <input class="hidden" name="type" value="update" />
                    <input class="hidden" name="categoryID" value="${categoryID}" />

                    <button type="submit">Save</button>

                </form>

                <!-- END BLOCK CODE -->

            </div>

        </div>
    </body>
</html>
