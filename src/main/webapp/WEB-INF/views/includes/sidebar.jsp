<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<div class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon">&#9733;</div>
        <div>
            <div class="brand-text">FinanceHub</div>
            <div class="brand-sub">Dashboard</div>
        </div>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-section-title">Main Menu</div>
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-item ${activePage == 'dashboard' ? 'active' : ''}">
            <span class="nav-icon">&#9632;</span>
            Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/records" class="nav-item ${activePage == 'records' ? 'active' : ''}">
            <span class="nav-icon">&#9776;</span>
            Financial Records
        </a>

        <sec:authorize access="hasRole('ADMIN')">
            <div class="nav-section-title">Administration</div>
            <a href="${pageContext.request.contextPath}/users" class="nav-item ${activePage == 'users' ? 'active' : ''}">
                <span class="nav-icon">&#9823;</span>
                User Management
            </a>
        </sec:authorize>
    </nav>

    <div class="sidebar-footer">
        <div class="user-profile">
            <div class="user-avatar">
                <sec:authentication property="name" var="username" />
                ${username.substring(0,1).toUpperCase()}
            </div>
            <div class="user-info">
                <div class="user-name">${username}</div>
                <div class="user-role">
                    <sec:authentication property="authorities" var="authorities" />
                    <c:forEach items="${authorities}" var="auth">
                        ${auth.authority.replace('ROLE_', '')}
                    </c:forEach>
                </div>
            </div>
        </div>
        <form action="${pageContext.request.contextPath}/logout" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            <button type="submit" class="logout-btn">&#10144; Sign Out</button>
        </form>
    </div>
</div>
