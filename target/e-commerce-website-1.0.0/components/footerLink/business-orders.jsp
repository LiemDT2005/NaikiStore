<%-- 
    Document   : business-orders
    Author     : Tran Gia Dat - CE190694
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="/components/header/header.jsp"%>

<div class="container my-5">
    <div class="page-header mb-4 pb-2 border-bottom">
        <h2 class="mb-1">Business Orders</h2>
        <p class="text-muted mb-0">Bulk purchases and corporate solutions tailored for your organization.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Why Choose Naiki</h5>
                    <ul class="mb-0">
                        <li>Exclusive bulk discounts</li>
                        <li>Premium product quality</li>
                        <li>Fast and reliable nationwide delivery</li>
                        <li>Dedicated corporate support</li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">How to Order</h5>
                    <ol class="mb-0 ps-3">
                        <li>Prepare your product list and quantities.</li>
                        <li>Email <strong>business@naiki.vn</strong> or call <strong>1800 0000</strong>.</li>
                        <li>Receive a customized quote and delivery timeline.</li>
                    </ol>
                </div>
            </div>
        </div>
    </div>

    <div class="mt-4">
        <a class="btn btn-danger" href="mailto:business@naiki.vn">Contact Sales</a>
    </div>
</div>
<%@include file="/components/footer/footer.jsp"%>