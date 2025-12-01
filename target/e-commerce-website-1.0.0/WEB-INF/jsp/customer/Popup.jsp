<%-- 
    Document   : Popup
    Created on : Oct 18, 2025, 10:50:56 PM
    Author     : Dang Thanh Liem - CE190697
--%>
<%-- Popup Component (dùng sessionScope.status, sessionScope.message, sessionScope.typePopup) --%>
<%-- Popup Component: generic (no order confirmation logic) --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${not empty sessionScope.status}">
    <%-- Defaults --%>
    <c:set var="tp" value="${empty sessionScope.typePopup ? 'Info' : sessionScope.typePopup}" />
    <c:set var="title" value="Notification" />
    <c:set var="iconClass" value="bi-info-circle-fill text-primary" />

    <%-- Actions (optional) --%>
    <c:set var="primaryHref" value="#" />
    <c:set var="primaryText" value="OK" />
    <c:set var="secondaryHref" value="#" />
    <c:set var="secondaryText" value="" />

    <c:choose>
        <c:when test="${tp == 'AddToCart'}">
            <c:set var="title" value="Item added to cart" />
            <c:set var="iconClass" value="bi-cart-check-fill text-success" />

            <c:set var="primaryHref" value="#" />
            <c:set var="primaryText" value="OK" />

            <c:set var="secondaryHref" value="" />
            <c:set var="secondaryText" value="" />
        </c:when>

        <c:when test="${tp == 'LoginRequired'}">
            <c:set var="title" value="Please sign in to continue" />
            <c:set var="iconClass" value="bi-lock-fill text-warning" />
            <c:set var="primaryHref" value="${pageContext.request.contextPath}/auth/login" />
            <c:set var="primaryText" value="Sign in" />
            <c:set var="secondaryHref" value="" />
            <c:set var="secondaryText" value="" />
        </c:when>

        <c:when test="${tp == 'Warning'}">
            <c:set var="title" value="Please check again" />
            <c:set var="iconClass" value="bi-exclamation-triangle-fill text-warning" />
            <c:set var="primaryText" value="OK" />
        </c:when>

        <c:when test="${tp == 'Error'}">
            <c:set var="title" value="Something went wrong" />
            <c:set var="iconClass" value="bi-x-circle-fill text-danger" />
            <c:set var="primaryText" value="Close" />
        </c:when>

        <c:otherwise>
            <c:set var="title" value="Notification" />
            <c:set var="iconClass" value="bi-info-circle-fill text-primary" />
            <c:set var="primaryText" value="OK" />
        </c:otherwise>
    </c:choose>

    <div id="popup" class="popup show">
        <div class="popup-content">
            <i class="bi ${iconClass}" style="font-size: 2rem;"></i>
            <h5 class="mt-2 mb-1">${title}</h5>
            <p class="mt-1 mb-3">${sessionScope.message}</p>

            <div class="d-flex gap-2 justify-content-center">
                <button type="button" class="btn btn-primary" onclick="closePopup()">
                    ${primaryText}
                </button>

                <c:if test="${not empty secondaryText}">
                    <a href="${secondaryHref}" class="btn btn-outline-secondary">${secondaryText}</a>
                </c:if>
            </div>
        </div>
    </div>

    <style>
        .popup {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.4);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1050;
        }
        .popup-content {
            background: #fff;
            padding: 25px 32px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            animation: fadeIn .25s ease;
            max-width: 420px;
            width: calc(100% - 32px);
        }
        @keyframes fadeIn {
            from {
                opacity:0;
                transform: scale(.96)
            }
            to {
                opacity:1;
                transform: scale(1)
            }
        }
    </style>

    <script>
        function closePopup() {
            const p = document.getElementById('popup');
            if (p)
                p.remove();
        }
        // click ra ngoài để đóng
        document.addEventListener('click', e => {
            if (e.target.id === 'popup')
                closePopup();
        });
    </script>

    <%-- Clear only the used popup vars --%>
    <c:remove var="status" scope="session" />
    <c:remove var="message" scope="session" />
    <c:remove var="typePopup" scope="session" />
</c:if>
