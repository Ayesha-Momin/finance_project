<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Financial Records - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <c:set var="activePage" value="records" scope="request" />
    <div class="app-layout">
        <jsp:include page="includes/sidebar.jsp" />

        <main class="main-content">
            <div class="page-header page-header-actions">
                <div>
                    <h1>Financial Records</h1>
                    <p>Manage income and expense records</p>
                </div>
                <sec:authorize access="hasAnyRole('ANALYST', 'ADMIN')">
                    <a href="${pageContext.request.contextPath}/records/new" class="btn btn-primary">+ Add Record</a>
                </sec:authorize>
            </div>

            <!-- Flash Messages -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">&#10004; ${successMessage}</div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">&#9888; ${errorMessage}</div>
            </c:if>

            <!-- Filters -->
            <div class="filter-bar">
                <form action="${pageContext.request.contextPath}/records" method="get" style="display:flex;gap:10px;align-items:center;flex-wrap:wrap;">
                    <select name="type" class="form-control" onchange="this.form.submit()">
                        <option value="">All Types</option>
                        <option value="INCOME" ${selectedType == 'INCOME' ? 'selected' : ''}>Income</option>
                        <option value="EXPENSE" ${selectedType == 'EXPENSE' ? 'selected' : ''}>Expense</option>
                    </select>
                    <select name="category" class="form-control" onchange="this.form.submit()">
                        <option value="">All Categories</option>
                        <c:forEach items="${categories}" var="cat">
                            <option value="${cat}" ${selectedCategory == cat ? 'selected' : ''}>${cat}</option>
                        </c:forEach>
                    </select>
                    <c:if test="${not empty selectedType || not empty selectedCategory}">
                        <a href="${pageContext.request.contextPath}/records" class="btn btn-outline btn-sm">Clear Filters</a>
                    </c:if>
                </form>
            </div>

            <!-- Records Table -->
            <div class="card">
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Type</th>
                                <th>Category</th>
                                <th class="text-right">Amount</th>
                                <th>Date</th>
                                <th>Created By</th>
                                <sec:authorize access="hasAnyRole('ANALYST', 'ADMIN')">
                                    <th>Actions</th>
                                </sec:authorize>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty records}">
                                    <c:forEach items="${records}" var="record">
                                        <tr>
                                            <td>
                                                <strong>${record.title}</strong>
                                                <c:if test="${not empty record.description}">
                                                    <br><small class="text-muted">${record.description}</small>
                                                </c:if>
                                            </td>
                                            <td>
                                                <span class="badge ${record.type == 'INCOME' ? 'badge-income' : 'badge-expense'}">
                                                    ${record.type}
                                                </span>
                                            </td>
                                            <td>${record.category}</td>
                                            <td class="text-right fw-bold ${record.type == 'INCOME' ? 'text-success' : 'text-danger'}">
                                                ${record.type == 'INCOME' ? '+' : '-'}&#8377;<fmt:formatNumber value="${record.amount}" pattern="#,##0.00"/>
                                            </td>
                                            <td>${record.recordDate}</td>
                                            <td>${record.createdBy != null ? record.createdBy.fullName : '-'}</td>
                                            <sec:authorize access="hasAnyRole('ANALYST', 'ADMIN')">
                                                <td>
                                                    <div class="actions-cell">
                                                        <a href="${pageContext.request.contextPath}/records/edit/${record.id}" class="btn btn-outline btn-sm">Edit</a>
                                                        <sec:authorize access="hasRole('ADMIN')">
                                                            <form action="${pageContext.request.contextPath}/records/delete/${record.id}" method="post" style="display:inline;"
                                                                  onsubmit="return confirm('Are you sure you want to delete this record?');">
                                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                                <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                                            </form>
                                                        </sec:authorize>
                                                    </div>
                                                </td>
                                            </sec:authorize>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <div class="icon">&#128196;</div>
                                                <h3>No records found</h3>
                                                <p>Start by adding your first financial record.</p>
                                            </div>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
