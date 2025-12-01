<%-- 
    Document   : add_inventory
    Created on : Nov 3, 2025, 10:47:23 AM
    Author     : PhucTDMCE190744
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/manager.css?v=<%= System.currentTimeMillis()%>">
        <title>Add Invoice</title>
    </head>
    <body>
        <div class="page-container d-flex flex-column">
            <%@include file="../../../components/common/sidebar.jsp" %>

            <!-- Main inner content takes full height -->
            <div class="main-content main-items justify-content-center align-items-center px-3" id="content-area">
                <!-- Code trong phạm vi block code bên dưới -->
                <!-- START BLOCK CODE -->

                <h1>Add Invoice</h1>

                <c:choose>
                    <c:when test="${status == true}">
                        <div class="text-success">
                            Added invoice successfully!
                        </div>
                    </c:when>
                    <c:when test="${status == false}">
                        <div class="text-danger">
                            Added invoice failed!
                        </div>
                    </c:when>
                </c:choose>
                
                <div class="w-100 d-flex justify-content-end">
                    <div class="mt-4 mb-2 me-3 d-flex">
                        <a class="category-add-link mb-3 p-2 d-flex justify-content-center align-items-center" href="${pageContext.request.contextPath}/manager/product?type=add">
                            Add Product
                        </a>
                    </div>
                </div>

                <form class="w-100 d-flex flex-column" action="${pageContext.request.contextPath}/manager/inventory" method="POST">
                    <label class="mb-2" for="supplier">Supplier:</label>
                    <input class="mb-3" name="supplier" type="text" required />

                    <label class="mb-2" for="dropdown">Product:</label>
                    <div id="dropdown" class="w-100 mb-3">
                        <div id="selected" onClick="dropBox();" class="w-10 px-2 py-1 text-white">Choose product</div>
                        <ul id="options" class="hidden w-100">
                            <c:forEach var="entry" items="${list}">
                                <c:if test="${not empty entry.value}">
                                    <c:forEach var="product" items="${entry.value}">
                                        <c:forEach var="variants" items="${product.productVariant}">
                                            <li onClick="chosenProduct(event);" class="product-item w-100 p-4 gap-2">
                                                <div class="w-25 d-flex flex-column gap-1">
                                                    <div>Name:</div>
                                                    <div class="">${product.productName}</div>
                                                </div>
                                                <div class="w-25 d-flex flex-column gap-1">
                                                    <div>Category:</div>
                                                    <div class="">${entry.key.categoryName}</div>
                                                </div>
                                                <div class="w-25 d-flex flex-column gap-1">
                                                    <div>Size:</div>
                                                    <div class="">${variants.size}</div>
                                                </div>
                                                <div class="w-25 d-flex flex-column gap-1">
                                                    <div>Color:</div>
                                                    <div class="">${variants.color}</div>
                                                </div>
                                                <div class="w-25 d-flex flex-column gap-1">
                                                    <div>Price:</div>
                                                    <div class="">${product.price} VNĐ</div>
                                                </div>
                                                <div class="w-25 hidden">
                                                    <div>Product ID:</div>
                                                    <div class="">${product.productId}</div>
                                                </div>
                                                <div class="w-25 hidden">
                                                    <div>Product Variant ID:</div>
                                                    <div class="">${variants.productVariantID}</div>
                                                </div>
                                                <div class="d-flex flex-column gap-1">
                                                    <div></div>
                                                    <img class="image-variant" src="${variants.imageURL}" alt="Ảnh" />
                                                </div>
                                            </li>
                                        </c:forEach>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                        </ul>
                    </div>

                    <div id="product-selected">
                        <div class="product-totalcost mb-3">Total cost of all products: <span>0 VNĐ</span></div>
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>Index</th>
                                    <th>Product Name</th>
                                    <th>Category</th>
                                    <th>Size</th>
                                    <th>Color</th>
                                    <th>Price</th>
                                    <th>Quantity</th>
                                    <th>Total Cost</th>
                                </tr>
                            </thead>
                            <tbody id="product-selected-body" class="">
                            </tbody>
                        </table>
                    </div>

                    <input class="hidden" name="staffID" value="${staff.staffID}" />
                    <input class="hidden" name="type" value="add" />

                    <button type="submit">Add</button>

                </form>

                <!-- END BLOCK CODE -->

            </div>

        </div>
        <script>
            var bodyArr = [];

            const dropBox = () => {
                const $options = document.getElementById("options");

                $options.classList.toggle("hidden");
            };

            const chosenProduct = (e) => {
                const $options = document.getElementById("options");
                const $body = document.getElementById("product-selected-body");
                const $product = e.currentTarget.children;
                var bodyString = "";

                bodyArr.push(`<tr>
                        <td>` + (bodyArr.length + 1) + `</td>
                        <td>` + $product[0].children[1].textContent + `</td>
                        <td>` + $product[1].children[1].textContent + `</td>
                        <td>` + $product[2].children[1].textContent + `</td>
                        <td>` + $product[3].children[1].textContent + `</td>
                        <td class='product-price'>` + $product[4].children[1].textContent + `</td>
                        <td>
                            <input class='product-quantity' name='productQuantity' onChange='changeQuantity(` + (bodyArr.length + 1) + `);' type='number' required />
                        </td>
                        <td class='product-cost'>0 VNĐ</td>
                        <input class='hidden' name='productPrice' value='` + $product[4].children[1].textContent.split(" ")[0] + `' />
                        <input class='hidden' name='productCost' value='` + 0 + `' />
                        <input class='hidden' name='productID' value='` + $product[5].children[1].textContent + `' />
                        <input class='hidden' name='productVariantID' value='` + $product[6].children[1].textContent + `' />
                    </tr>`);


                for (var i = 0; i < bodyArr.length; i++) {
                    bodyString += bodyArr[i];
                }

                $body.innerHTML = bodyString;

                $options.classList.toggle("hidden");
            };

            const changeQuantity = (index) => {
                const $body = document.getElementById("product-selected-body");
                const item = $body.querySelectorAll("tr")[index - 1];

                const productPrice = item.querySelector(".product-price").textContent.split(" ")[0];
                const productQuantity = item.querySelector(".product-quantity").value;
                const productCost = parseFloat(productPrice * productQuantity);
                const $productCost = item.querySelector(".product-cost");
                const $productCostAll = item.querySelectorAll(".product-cost");
                const $productTotalCost = document.getElementById("product-selected")
                        .querySelector(".product-totalcost")
                        .children[0];

                var productTotalCost = 0;

                for (var i = 0; i < $productCostAll.length; i++) {
                    productTotalCost += parseFloat($productCostAll[i].textContent.split(" ")[0]);
                }

                console.log(productTotalCost);

                $productCost.innerText = productCost + " VNĐ";
                $productTotalCost.innerText = (parseFloat($productTotalCost.textContent.split(" ")[0]) + parseFloat(productCost)) + " VNĐ";

                console.log(productCost);

                var newString = `<tr>
                        <td>` + index + `</td>
                        <td>` + item.children[1].textContent + `</td>
                        <td>` + item.children[2].textContent + `</td>
                        <td>` + item.children[3].textContent + `</td>
                        <td>` + item.children[4].textContent + `</td>
                        <td class='product-price'>` + item.children[5].textContent + `</td>
                        <td>
                            <input class='product-quantity' name='productQuantity' onChange='changeQuantity(` + index + `);' value='` + productQuantity + `' type='number' required />
                        </td>
                        <td class='product-cost'>` + productCost + ' VNĐ' + `</td>
                        <input class='hidden' name='productPrice' value='` + item.children[5].textContent.split(" ")[0] + `' />
                        <input class='hidden' name='productCost' value='` + productCost + `' />
                        <input class='hidden' name='productID' value='` + item.children[6].textContent + `' />
                        <input class='hidden' name='productVariantID' value='` + item.children[7].textContent + `' />
                    </tr>`;

                bodyArr[index - 1] = newString;
            };
        </script>
    </body>
</html>