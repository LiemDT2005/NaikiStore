<%-- 
    Document   : Returns
    Author     : Tran Gia Dat - CE190694
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="/components/header/header.jsp"%>

<div class="container my-5">
    <div class="page-header mb-4 pb-2 border-bottom">
        <h2 class="mb-1">Returns Policy</h2>
        <p class="text-muted mb-0">If you're not satisfied, we're here to help.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Eligibility</h5>
                    <ul class="mb-0">
                        <li>Returns accepted within 14 days of purchase.</li>
                        <li>Items must be unused and in original packaging with tags.</li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Refunds</h5>
                    <ul class="mb-0">
                        <li>Refunds processed within 5-7 business days after approval.</li>
                        <li>Original payment method will be credited.</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <div class="mt-4">
        <a class="btn btn-outline-danger" href="${pageContext.request.contextPath}/components/footerLink/contact.jsp">Need help? Contact us</a>
    </div>
</div>


<%@include file="/components/footer/footer.jsp"%>