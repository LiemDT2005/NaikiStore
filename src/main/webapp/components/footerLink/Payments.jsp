<%-- 
    Document   : Payments
    Author     : Tran Gia Dat - CE190694
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="/components/header/header.jsp"%>

<div class="container my-5">
    <div class="page-header mb-4 pb-2 border-bottom">
        <h2 class="mb-1">Payment Options</h2>
        <p class="text-muted mb-0">Secure and convenient methods to complete your purchase.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Cards & E-Wallets</h5>
                    <ul class="mb-0">
                        <li>Credit/Debit Cards (Visa, MasterCard)</li>
                        <li>E-Wallets (MoMo, ZaloPay)</li>
                    </ul>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Other Methods</h5>
                    <ul class="mb-0">
                        <li>Cash on Delivery (COD)</li>
                        <li>Bank Transfer</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="/components/footer/footer.jsp"%>