<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Feedback Detail</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            .star {
                color: #ccc;
                font-size: 1.8rem;
                cursor: pointer;
                transition: color 0.2s;
            }
            .star.filled {
                color: #ffc107;
            }
            .product-img {
                width: 150px;
                height: 150px;
                object-fit: cover;
                border-radius: 10px;
                border: 1px solid #ddd;
            }
            .card {
                border-radius: 15px;
            }
            textarea {
                resize: none;
            }
        </style>
    </head>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <body>
        <div class="container my-5">
            <h3 class="mb-4 text-center fw-bold">Feedback Detail</h3>

            <div class="card shadow p-4">
                <!-- Product Info -->
                <div class="d-flex align-items-center mb-4">
                    <img src="${product.imageUrl}" alt="${product.productName}" class="product-img me-3">
                    <div>
                        <h5 class="mb-1">${product.productName}</h5>
                        <p class="text-muted mb-0">Product ID: ${product.productId}</p>
                        <p class="text-muted mb-0">Size: ${pv.size}</p>
                        <p class="text-muted mb-0">Color: ${pv.color}</p>
                    </div>
                </div>

                <!-- Feedback Section -->
                <c:choose>
                    <c:when test="${not empty feedback}">
                        <!-- EDIT FEEDBACK FORM -->
                        <form action="feedback" method="post" class="border-top pt-3" onsubmit="return validateFeedbackForm();">
                            <input type="hidden" name="action" value="edit">
                            <input type="hidden" name="feedbackId" value="${feedback.feedbackId}">
                            <input type="hidden" name="productVariantId" value="${pv.productVariantId}">
                            <input type="hidden" name="productId" value="${product.productId}">
                            <input type="hidden" name="orderId" value="${orderId}">

                            <div class="mb-3">
                                <label class="form-label fw-bold">Customer:</label>
                                <input type="text" class="form-control" value="${sessionScope.user.customerName}" readonly>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Rating:</label>
                                <div id="rating" class="mb-2">
                                    <c:forEach var="i" begin="1" end="5">
                                        <input type="radio" id="star${i}" name="rating" value="${i}" hidden
                                               <c:if test="${feedback.rating == i}">checked</c:if>>
                                        <label for="star${i}" class="star ${i <= feedback.rating ? 'filled' : ''}">&#9733;</label>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Comment:</label>
                                <textarea name="comment" class="form-control" rows="3">${feedback.comment}</textarea>
                                <small id="commentError" class="text-danger"></small>
                            </div>

                            <div class="d-flex justify-content-between">
                                <div>
                                    <button type="submit" class="btn btn-warning btn-sm">Edit</button>
                                    <button
                                        onclick="confirmDelete(); return false;"
                                        class="btn btn-danger btn-sm">Delete</button>
                                </div>
                                <a href="orderDetail?orderID=${orderId}" class="btn btn-secondary btn-sm">
                                    ← Back
                                </a>
                            </div>
                        </form>
                        <form id="deleteForm" action="feedback" method="post" style="display:none;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="productVariantId" value="${pv.productVariantId}">
                            <input type="hidden" name="productId" value="${product.productId}">
                            <input type="hidden" name="orderId" value="${orderId}">
                        </form>
                    </c:when>

                    <c:otherwise>
                        <!-- CREATE FEEDBACK FORM -->
                        <form action="feedback" method="post" class="border-top pt-3" onsubmit="return validateFeedbackForm();">
                            <input type="hidden" name="action" value="create">
                            <input type="hidden" name="productId" value="${product.productId}">
                            <input type="hidden" name="productVariantId" value="${pv.productVariantId}">
                            <input type="hidden" name="orderId" value="${orderId}">

                            <div class="mb-3">
                                <label class="form-label fw-bold">Customer:</label>
                                <input type="text" class="form-control" value="${sessionScope.user.customerName}" readonly>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Rating:</label>
                                <div id="rating" class="mb-2">
                                    <c:forEach var="i" begin="1" end="5">
                                        <input type="radio" id="star${i}" name="rating" value="${i}" hidden>
                                        <label for="star${i}" class="star">&#9733;</label>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Comment:</label>
                                <textarea name="comment" class="form-control" rows="3" placeholder="Write your comment..."></textarea>
                                <small id="commentError" class="text-danger"></small>
                            </div>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">Submit Feedback</button>
                                <a href="orderDetail?orderID=${orderId}" class="btn btn-secondary">← Back</a>
                            </div>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <c:if test="${not empty messageFeedback}">
            <script>
                Swal.fire({
                    icon: '${status}' === 'success' ? 'success' : 'error',
                    title: '${messageFeedback}',
                    showConfirmButton: false,
                    timer: 1500
                });
            </script>
        </c:if>
        <script>
            // Interactive rating selection
            document.querySelectorAll('.star').forEach(star => {
                star.addEventListener('click', e => {
                    const selected = e.target;
                    const stars = [...document.querySelectorAll('.star')];
                    const index = stars.indexOf(selected);
                    stars.forEach((s, i) => {
                        s.classList.toggle('filled', i <= index);
                    });
                });
            });
            function confirmDelete() {
                if (confirm('Are you sure you want to delete this feedback?')) {
                    document.getElementById('deleteForm').submit();
                }
            }
            function validateFeedbackForm() {
                const rating = document.querySelector('input[name="rating"]:checked');
                const commentField = document.querySelector('textarea[name="comment"]');
                const commentError = document.getElementById('commentError');
                const comment = commentField.value.trim();

                // Biểu thức chính quy: 1–255 ký tự, bao gồm chữ, số, dấu, dấu cách
                const regex = /^(?=.*\S)[\p{L}\p{N}\s.,!?()\-:;]{1,255}$/u;

                // Reset lỗi
                commentError.textContent = '';

                // Check rating
                if (!rating) {
                    Swal.fire({
                        icon: 'warning',
                        title: 'Please select a rating!',
                        timer: 1500,
                        showConfirmButton: false
                    });
                    return false;
                }

                // Check comment
                if (comment === '') {
                    commentError.textContent = 'Please enter your comment.';
                    commentField.focus();
                    return false;
                }

                if (!regex.test(comment)) {
                    commentError.textContent = 'Comment must be 1–255 characters (letters, numbers, punctuation, and spaces allowed).';
                    commentField.focus();
                    return false;
                }

                return true; // ✅ Passed validation
            }
        </script>

    </body>
</html>
