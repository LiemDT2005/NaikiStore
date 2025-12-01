<%-- 
    Document   : contact
    Author     : Tran Gia Dat - CE190694
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="/components/header/header.jsp"%>

<div class="container my-5">
    <div class="page-header mb-4 pb-2 border-bottom">
        <h2 class="mb-1">Contact Naiki</h2>
        <p class="text-muted mb-0">We'd love to hear from you. Fill out the form and our team will get back to you soon.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-5">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Contact Information</h5>
                    <p class="mb-2"><strong>Address:</strong> 5th Floor, SaigonCentre Tower, District 1, Ho Chi Minh City</p>
                    <p class="mb-2"><strong>Hotline:</strong> 1900 123 456</p>
                    <p class="mb-2"><strong>Email:</strong> support@naiki.vn</p>
                    <p class="mb-0"><strong>Support Hours:</strong> 8:00 AM - 8:00 PM (Mon - Sun)</p>
                </div>
            </div>
        </div>
        <div class="col-md-7">
            <div class="card h-100">
                <div class="card-body">
                    <h5 class="card-title">Send Us a Message</h5>
                    <form action="#" method="post" class="needs-validation" novalidate>
                        <div class="mb-3">
                            <label for="name" class="form-label">Your Name</label>
                            <input type="text" class="form-control" id="name" name="name" required>
                            <div class="invalid-feedback">Please enter your name.</div>
                        </div>
                        <div class="mb-3">
                            <label for="email" class="form-label">Your Email</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                            <div class="invalid-feedback">Please enter a valid email.</div>
                        </div>
                        <div class="mb-3">
                            <label for="message" class="form-label">Message</label>
                            <textarea class="form-control" id="message" name="message" rows="5" required></textarea>
                            <div class="invalid-feedback">Please enter your message.</div>
                        </div>
                        <button type="submit" class="btn btn-danger">Send Message</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="/components/footer/footer.jsp"%>
