<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <c:set var="activePage" value="users" scope="request" />
    <div class="app-layout">
        <jsp:include page="includes/sidebar.jsp" />

        <main class="main-content">
            <div class="page-header page-header-actions">
                <div>
                    <h1>User Management</h1>
                    <p>Manage user accounts and role assignments</p>
                </div>
                <a href="${pageContext.request.contextPath}/users/new" class="btn btn-primary">+ Add User</a>
            </div>

            <!-- Flash Messages -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">&#10004; ${successMessage}</div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">&#9888; ${errorMessage}</div>
            </c:if>

            <!-- Users Table -->
            <div class="card">
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>User</th>
                                <th>Username</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Status</th>
                                <th>Created</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty users}">
                                    <c:forEach items="${users}" var="u">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-center gap-1">
                                                    <div class="user-avatar" style="width:32px;height:32px;font-size:12px;">
                                                        ${u.fullName.substring(0,1).toUpperCase()}
                                                    </div>
                                                    <strong>${u.fullName}</strong>
                                                </div>
                                            </td>
                                            <td>${u.username}</td>
                                            <td>${u.email != null ? u.email : '-'}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${u.role.name == 'ADMIN'}">
                                                        <span class="badge badge-admin">${u.role.name}</span>
                                                    </c:when>
                                                    <c:when test="${u.role.name == 'ANALYST'}">
                                                        <span class="badge badge-analyst">${u.role.name}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-viewer">${u.role.name}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <span class="badge ${u.active ? 'badge-active' : 'badge-inactive'}">
                                                    ${u.active ? 'Active' : 'Inactive'}
                                                </span>
                                            </td>
                                            <td>${u.createdAt != null ? u.createdAt.toLocalDate() : '-'}</td>
                                            <td>
                                                <div class="actions-cell">
                                                    <a href="${pageContext.request.contextPath}/users/edit/${u.id}" class="btn btn-outline btn-sm">Edit</a>
                                                    <form action="${pageContext.request.contextPath}/users/toggle/${u.id}" method="post" style="display:inline;">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                        <button type="submit" class="btn ${u.active ? 'btn-danger' : 'btn-success'} btn-sm">
                                                            ${u.active ? 'Deactivate' : 'Activate'}
                                                        </button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7">
                                            <div class="empty-state">
                                                <div class="icon">&#128100;</div>
                                                <h3>No users found</h3>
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
