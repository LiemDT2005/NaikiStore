<%-- 
    Document   : product-recall
    Author     : Tran Gia Dat - CE190694
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="/components/header/header.jsp"%>

<div class="container my-5">
    <div class="page-header mb-4 pb-2 border-bottom">
        <h2 class="mb-1">Product Recall</h2>
        <p class="text-muted mb-0">Your safety is our top priority.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">1. Notification</h5>
                    <p class="mb-0">We will notify you by email or phone if a purchased product is recalled.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">2. Return Instructions</h5>
                    <p class="mb-0">Bring the product to the nearest Naiki store or contact support for free return options.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">3. Refund or Replacement</h5>
                    <p class="mb-0">Choose between a full refund or a replacement of equal value.</p>
                </div>
            </div>
        </div>
    </div>

    <div class="mt-4">
        <div class="alert alert-light border mb-0">
            For assistance, call <strong>1800 0000</strong> or email <a href="mailto:support@naiki.vn">support@naiki.vn</a>.
        </div>
    </div>
</div>
<%@include file="/components/footer/footer.jsp"%>