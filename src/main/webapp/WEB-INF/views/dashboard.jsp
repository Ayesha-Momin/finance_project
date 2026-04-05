<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
</head>
<body>
    <c:set var="activePage" value="dashboard" scope="request" />
    <div class="app-layout">
        <jsp:include page="includes/sidebar.jsp" />

        <main class="main-content">
            <div class="page-header">
                <h1>Dashboard Overview</h1>
                <p>Real-time financial analytics and insights</p>
            </div>

            <!-- Stats Cards -->
            <div class="stats-grid">
                <div class="stat-card income">
                    <div class="stat-info">
                        <div class="stat-label">Total Income</div>
                        <div class="stat-value">&#8377;<fmt:formatNumber value="${summary.totalIncome}" pattern="#,##0.00" /></div>
                    </div>
                </div>

                <div class="stat-card expense">
                    <div class="stat-info">
                        <div class="stat-label">Total Expenses</div>
                        <div class="stat-value">&#8377;<fmt:formatNumber value="${summary.totalExpenses}" pattern="#,##0.00" /></div>
                    </div>
                </div>

                <div class="stat-card balance">
                    <div class="stat-info">
                        <div class="stat-label">Net Balance</div>
                        <div class="stat-value">&#8377;<fmt:formatNumber value="${summary.netBalance}" pattern="#,##0.00" /></div>
                    </div>
                </div>

                <div class="stat-card records">
                    <div class="stat-info">
                        <div class="stat-label">Total Records</div>
                        <div class="stat-value">${summary.totalRecords}</div>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="charts-grid">


                <div class="card">
                    <div class="card-header">
                        <h3>Expense Breakdown</h3>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="expenseChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Category Breakdowns -->
            <div class="charts-grid">
                <div class="card">
                    <div class="card-header">
                        <h3>Income by Category</h3>
                        <span class="badge badge-income">${summary.incomeCount} records</span>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty summary.incomeByCategory}">
                                <ul class="category-list">
                                    <c:forEach items="${summary.incomeByCategory}" var="cat">
                                        <li class="category-item">
                                            <span class="category-name">${cat.category}</span>
                                            <span class="category-amount text-success">&#8377;<fmt:formatNumber value="${cat.total}" pattern="#,##0.00" /></span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state">
                                    <p>No income records yet.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <h3>Expense by Category</h3>
                        <span class="badge badge-expense">${summary.expenseCount} records</span>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty summary.expenseByCategory}">
                                <ul class="category-list">
                                    <c:forEach items="${summary.expenseByCategory}" var="cat">
                                        <li class="category-item">
                                            <span class="category-name">${cat.category}</span>
                                            <span class="category-amount text-danger">&#8377;<fmt:formatNumber value="${cat.total}" pattern="#,##0.00" /></span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state">
                                    <p>No expense records yet.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script>
        // Expense Breakdown Doughnut
        const expenseCtx = document.getElementById('expenseChart').getContext('2d');
        const expenseLabels = [
            <c:forEach items="${summary.expenseByCategory}" var="cat" varStatus="s">
                '${cat.category}'<c:if test="${!s.last}">,</c:if>
            </c:forEach>
        ];
        const expenseAmounts = [
            <c:forEach items="${summary.expenseByCategory}" var="cat" varStatus="s">
                ${cat.total}<c:if test="${!s.last}">,</c:if>
            </c:forEach>
        ];
        const colors = ['blue', 'red', 'green', 'orange', 'purple', 'teal', 'brown', 'gray', 'pink'];

        new Chart(expenseCtx, {
            type: 'doughnut',
            data: {
                labels: expenseLabels,
                datasets: [{
                    data: expenseAmounts,
                    backgroundColor: colors.slice(0, expenseLabels.length),
                    borderWidth: 2,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '60%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: { font: { family: 'Arial', size: 11 } }
                    }
                }
            }
        });
    </script>
</body>
</html>