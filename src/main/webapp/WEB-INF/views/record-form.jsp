<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isEdit ? 'Edit' : 'New'} Record - FinanceHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <c:set var="activePage" value="records" scope="request" />
    <div class="app-layout">
        <jsp:include page="includes/sidebar.jsp" />

        <main class="main-content">
            <div class="page-header">
                <h1>${isEdit ? 'Edit Financial Record' : 'New Financial Record'}</h1>
                <p>${isEdit ? 'Update the record details below' : 'Enter the details for a new financial record'}</p>
            </div>

            <div class="card">
                <div class="card-body">
                    <div class="form-container">
                        <form:form modelAttribute="record"
                                   action="${pageContext.request.contextPath}/records/${isEdit ? 'edit/'.concat(record.id) : 'new'}"
                                   method="post">

                            <div class="form-group">
                                <label for="title">Title <span class="required">*</span></label>
                                <form:input path="title" id="title" cssClass="form-control" placeholder="e.g., Monthly Salary" />
                                <form:errors path="title" cssClass="form-error" />
                            </div>

                            <div class="form-group">
                                <label for="description">Description</label>
                                <form:textarea path="description" id="description" cssClass="form-control" placeholder="Optional description..." rows="3" />
                                <form:errors path="description" cssClass="form-error" />
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="amount">Amount <span class="required">*</span></label>
                                    <form:input path="amount" id="amount" type="number" step="0.01" min="0.01" cssClass="form-control" placeholder="0.00" />
                                    <form:errors path="amount" cssClass="form-error" />
                                </div>

                                <div class="form-group">
                                    <label for="type">Type <span class="required">*</span></label>
                                    <form:select path="type" id="type" cssClass="form-control">
                                        <form:option value="" label="Select type..." />
                                        <form:option value="INCOME" label="Income" />
                                        <form:option value="EXPENSE" label="Expense" />
                                    </form:select>
                                    <form:errors path="type" cssClass="form-error" />
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="category">Category <span class="required">*</span></label>
                                    <form:input path="category" id="category" cssClass="form-control" placeholder="e.g., Sales, Payroll, Rent" list="categoryList" />
                                    <datalist id="categoryList">
                                        <c:forEach items="${categories}" var="cat">
                                            <option value="${cat}" />
                                        </c:forEach>
                                    </datalist>
                                    <form:errors path="category" cssClass="form-error" />
                                </div>

                                <div class="form-group">
                                    <label for="recordDate">Date <span class="required">*</span></label>
                                    <form:input path="recordDate" id="recordDate" type="date" cssClass="form-control" />
                                    <form:errors path="recordDate" cssClass="form-error" />
                                </div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary">${isEdit ? 'Update Record' : 'Create Record'}</button>
                                <a href="${pageContext.request.contextPath}/records" class="btn btn-outline">Cancel</a>
                            </div>
                        </form:form>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
