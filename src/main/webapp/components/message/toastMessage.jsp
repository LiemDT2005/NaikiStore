<%-- 
    Document   : toastMessage
    Created on : 21 Oct 2025, 00:46:28
    Author     : Do Ho Gia Huy - CE191293
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- LƯU MESSAGE VÀO BIẾN TẠM + TẠO TIMESTAMP --%>
<c:set var="successMsg" value="${sessionScope.message}" />
<c:set var="errorMsg" value="${sessionScope.errorMessage}" />
<c:set var="msgTimestamp" value="<%= System.currentTimeMillis()%>" />

<%-- XÓA NGAY KHỎI SESSION --%>
<c:remove var="message" scope="session" />
<c:remove var="errorMessage" scope="session" />

<!-- jQuery + Toastr -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/js/toastr.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/css/toastr.min.css" />

<script>
    // AN TOÀN: Hiển thị message CHỈ 1 LẦN
    function showToastOnce(message, type, timestamp) {
        try {
            if (typeof (Storage) === "undefined") {
                if (type === 'success') {
                    toastr.success(message, 'Success', {timeOut: 4000, progressBar: true, closeButton: true});
                } else {
                    toastr.error(message, 'Error', {timeOut: 7000, progressBar: true, closeButton: true});
                }
                return;
            }

            var storageKey = 'toastTimestamp_' + type;
            var lastShown = localStorage.getItem(storageKey);

            if (!lastShown || lastShown !== String(timestamp)) {
                if (type === 'success') {
                    toastr.success(message, 'Success', {timeOut: 4000, progressBar: true, closeButton: true});
                } else {
                    toastr.error(message, 'Error', {timeOut: 7000, progressBar: true, closeButton: true});
                }
                localStorage.setItem(storageKey, timestamp);
            }
        } catch (e) {
            if (type === 'success') {
                toastr.success(message, 'Success', {timeOut: 4000, progressBar: true, closeButton: true});
            } else {
                toastr.error(message, 'Error', {timeOut: 7000, progressBar: true, closeButton: true});
            }
        }
    }

    // Hiển thị messages - chạy sau khi DOM và jQuery sẵn sàng
    $(document).ready(function() {
        <c:if test="${not empty successMsg}">
        var successMsg = '<c:out value="${successMsg}" escapeXml="true"/>';
        showToastOnce(successMsg.replace(/&#039;/g, "'"), 'success', '${msgTimestamp}');
        </c:if>

        <c:if test="${not empty errorMsg}">
        var errorMsg = '<c:out value="${errorMsg}" escapeXml="true"/>';
        showToastOnce(errorMsg.replace(/&#039;/g, "'"), 'error', '${msgTimestamp}');
        </c:if>
    });
</script>
