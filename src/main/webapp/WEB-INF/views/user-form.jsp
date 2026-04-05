<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isEdit ? 'Edit' : 'New'} User - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <c:set var="activePage" value="users" scope="request" />
    <div class="app-layout">
        <jsp:include page="includes/sidebar.jsp" />

        <main class="main-content">
            <div class="page-header">
                <h1>${isEdit ? 'Edit User' : 'Create New User'}</h1>
                <p>${isEdit ? 'Update user account details' : 'Add a new user to the system'}</p>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">&#9888; ${errorMessage}</div>
            </c:if>

            <div class="card">
                <div class="card-body">
                    <div class="form-container">
                        <form:form modelAttribute="user"
                            action="${pageContext.request.contextPath}/users/${isEdit ? 'edit/'.concat(user.id) : 'new'}"
                            method="post">

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="fullName">Full Name <span class="required">*</span></label>
                                    <form:input path="fullName" id="fullName" cssClass="form-control"
                                        placeholder="John Doe" />
                                    <form:errors path="fullName" cssClass="form-error" />
                                </div>

                                <div class="form-group">
                                    <label for="email">Email</label>
                                    <form:input path="email" id="email" type="email" cssClass="form-control"
                                        placeholder="user@company.com" />
                                    <form:errors path="email" cssClass="form-error" />
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="username">Username <span class="required">*</span></label>
                                    <form:input path="username" id="username" cssClass="form-control"
                                        placeholder="johndoe" readonly="${isEdit ? 'true' : 'false'}" />
                                    <form:errors path="username" cssClass="form-error" />
                                </div>

                                <div class="form-group">
                                    <label for="password">
                                        Password <c:if test="${!isEdit}"><span class="required">*</span></c:if>
                                    </label>
                                    <form:password path="password" id="password" cssClass="form-control"
                                        placeholder="${isEdit ? 'Leave blank to keep unchanged' : 'Min 6 characters'}" />
                                    <form:errors path="password" cssClass="form-error" />
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="roleId">Role <span class="required">*</span></label>
                                <select name="roleId" id="roleId" class="form-control" required>
                                    <option value="">Select a role...</option>
                                    <c:forEach items="${roles}" var="role">
                                        <option value="${role.id}" ${user.role != null && user.role.id == role.id ? 'selected' : ''}>
                                            ${role.name} - ${role.description}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary">${isEdit ? 'Update User' : 'Create User'}</button>
                                <a href="${pageContext.request.contextPath}/users" class="btn btn-outline">Cancel</a>
                            </div>
                        </form:form>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>