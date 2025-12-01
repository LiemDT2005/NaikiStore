<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Dashboard</title>
        <link rel="icon" href="${pageContext.request.contextPath}/assets/img/Favicon.png" type="image/x-icon">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="styles/manage.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

        <style>
            .main-content {
                margin-left: 250px;
                transition: margin-left 0.3s;
            }

            .dashboard-header {
                margin-bottom: 20px;
            }

            .ttr-wrapper {
                background: #f8f9fa;
                padding: 20px 30px;
                min-height: 100vh;
            }

            /* Card */
            .widget-card {
                border-radius: 12px;
                box-shadow: 0 3px 6px rgba(0,0,0,0.1);
                padding: 20px;
                color: #fff;
                margin-bottom: 20px;
            }

            .widget-bg1 {
                background: linear-gradient(135deg, #007bff, #00c6ff);
            }
            .widget-bg2 {
                background: linear-gradient(135deg, #28a745, #6ddf6d);
            }
            .widget-bg3 {
                background: linear-gradient(135deg, #ffc107, #ffde7d);
                color: #212529;
            }
            .widget-bg4 {
                background: linear-gradient(135deg, #dc3545, #ff7f7f);
            }

            .wc-title {
                font-size: 1.1rem;
                font-weight: 600;
            }

            .wc-stats {
                font-size: 1.8rem;
                font-weight: bold;
            }

            .widget-box {
                background: #fff;
                border-radius: 12px;
                padding: 20px;
                box-shadow: 0 3px 8px rgba(0,0,0,0.1);
                margin-bottom: 30px;
            }
        </style>
    </head>

    <body>
        <jsp:include page="/components/common/sidebar.jsp" />

        <div class="main-content" id="content-area">
            <main class="ttr-wrapper">
                <div class="container-fluid">

                    <!-- ===== CARDS ===== -->
                    <div class="row text-center">
                        <div class="col-md-6 col-lg-3">
                            <div class="widget-card widget-bg1">
                                <h4 class="wc-title">Total Revenue</h4>
                                <span class="wc-des">All Customs Value<br/>${currentMonth}</span>
                                <span class="wc-stats"><fmt:formatNumber value="${totalProfit}" pattern="###,##0"/>VND</span>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-3">
                            <div class="widget-card widget-bg2">
                                <h4 class="wc-title">New Feedbacks</h4>
                                <span class="wc-des">Customer Review<br/>${currentMonth}</span>
                                <span class="wc-stats">${totalFeedbacksInMonth}</span>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-3">
                            <div class="widget-card widget-bg3">
                                <h4 class="wc-title">New Orders</h4>
                                <span class="wc-des">Fresh Orders<br/>${currentMonth}</span>
                                <span class="wc-stats">${totalOrdersInMonth}</span>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-3">
                            <div class="widget-card widget-bg4">
                                <h4 class="wc-title">Total Users</h4>
                                <span class="wc-des">Accounts<br/>${currentMonth}</span>
                                <span class="wc-stats">${totalCustomers}</span>
                            </div>
                        </div>
                    </div>

                    <!-- ===== CHARTS ===== -->
                    <div class="row">

                        <!-- ===== LINE CHART ===== -->
                        <div class="col-lg-8 mb-4">
                            <div class="widget-box">
                                <div class="wc-title d-flex align-items-center">
                                    <h4 class="me-3">Revenue ${yearSelect}</h4>
                                </div>

                                <div class="widget-inner mt-3">
                                    <canvas id="lineChart" height="90"></canvas>
                                </div>
                            </div>
                        </div>

                        <!-- ===== PIE CHART ===== -->
                        <div class="col-lg-4 mb-4">
                            <div class="widget-box">
                                <h4 class="wc-title">Number of Orders Sold ${yearSelect}</h4>
                                <div class="mt-3">
                                    <canvas id="myPieChart" height="200"></canvas>
                                </div>
                            </div>
                        </div>

                        <!-- ===== BAR CHART ===== -->
                        <div class="col-lg-12 mb-4">
                            <div class="widget-box">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <h4 class="wc-title mb-0">
                                        Top 10 Staffs by Revenue in ${monthSelect}/${yearSelect}
                                    </h4>

                                    <!-- THÁNG + NĂM TRÊN CÙNG 1 HÀNG -->
                                    <div class="d-flex align-items-center gap-2">
                                        <!-- MONTH -->
                                        <select class="form-select w-auto" id="monthSelect" onchange="changeMonth(this)">
                                            <c:forEach items="${months}" var="m">
                                                <option value="${m}" ${monthSelect == m ? 'selected' : ''}>${m}</option>
                                            </c:forEach>
                                        </select>

                                        <!-- YEAR -->
                                        <select class="form-select w-auto" id="yearSelect" onchange="changeYear(this)">
                                            <c:forEach items="${years}" var="o">
                                                <option value="${o}" ${yearSelect == o ? 'selected' : ''}>${o}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>

                                <div class="mt-3">
                                    <canvas id="myBarChart" height="100"></canvas>
                                </div>
                            </div>
                        </div>

                    </div>

                </div>
            </main>
        </div>

        <!-- ========== JAVASCRIPT CHARTS ========== -->
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script>
                    /* ===== LINE CHART ===== */
                    const lineCtx = document.getElementById('lineChart').getContext('2d');
                    const revenueData = [
            <c:forEach var="r" items="${revenue}" varStatus="loop">
                ${r != null ? r : 0}<c:if test="${!loop.last}">,</c:if>
            </c:forEach>
                    ];

                    new Chart(lineCtx, {
                        type: 'line',
                        data: {
                            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                            datasets: [{
                                    label: 'Monthly Revenue (VND)',
                                    data: revenueData,
                                    borderColor: '#007bff',
                                    backgroundColor: 'rgba(0,123,255,0.2)',
                                    fill: true,
                                    tension: 0.4
                                }]
                        },
                        options: {
                            scales: {y: {beginAtZero: true}}
                        }
                    });

                    /* ===== PIE CHART ===== */
                    const pieCtx = document.getElementById('myPieChart').getContext('2d');
                    const ordersData = [
            <c:choose>
                <c:when test="${not empty numberOfOrdersList}">
                    <c:forEach var="n" items="${numberOfOrdersList}" varStatus="loop">
                        ${n != null ? n : 0}<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
                </c:otherwise>
            </c:choose>
                    ];

                    new Chart(pieCtx, {
                        type: 'pie',
                        data: {
                            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                            datasets: [{data: ordersData}]
                        }
                    });

                    /* ===== BAR CHART ===== */
                    const barCtx = document.getElementById('myBarChart').getContext('2d');
                    var staffNames = [];
                    var orderCounts = [];

            <c:forEach items="${topStaffs}" var="staff">
                    staffNames.push("${staff['Staff'].staffID} - ${staff['Staff'].staffName}");
                        orderCounts.push(${staff['RevenuePerStaff']});
            </c:forEach>;

                        new Chart(barCtx, {
                            type: 'bar',
                            data: {
                                labels: staffNames,
                                datasets: [{
                                        label: 'Revenue per Staff',
                                        data: orderCounts
                                    }]
                            },
                            options: {
                                scales: {
                                    y: {beginAtZero: true, title: {display: true, text: 'Revenue (VND)'}}
                                }
                            }
                        });

                        /* ===== YEAR / MONTH CHANGE ===== */
                        function changeYear(sel) {
                            const y = sel.value;
                            const m = document.getElementById("monthSelect").value;
                            window.location.href = 'dashboard?year=' + y + '&month=' + m;
                        }

                        function changeMonth(sel) {
                            const m = sel.value;
                            const y = document.getElementById("yearSelect").value;
                            window.location.href = 'dashboard?year=' + y + '&month=' + m;
                        }
        </script>

    </body>
</html>
