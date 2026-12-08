<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Loan Leads</title><link rel="stylesheet" href="<c:url value='/css/style.css'/>"></head>
<body>
<jsp:include page="fragments.jsp"/>
<main class="container"><p class="eyebrow">CUSTOMER PIPELINE</p><h1>Loan Leads</h1><p>Manage and track loan applicants.</p>
    <div class="actions"><form class="search" action="/leads" method="get"><input name="q" value="<c:out value='${q}'/>" placeholder="Search by customer name or mobile">
        <select name="loanType">
            <option value="">All loan types</option>
            <c:forEach var="t" items="${['Personal Loan','Home Loan','Business Loan','Car Loan','Education Loan']}">
                <option value="${t}" ${t == loanType ? 'selected' : ''}>${t}</option>
            </c:forEach>
        </select><button class="button" type="submit">Search</button></form><a class="button" href="/leads/new">+ Add Lead</a></div>
    <section class="panel">
        <c:if test="${empty leads}"><p>No loan leads found.</p></c:if>
        <c:if test="${not empty leads}">
        <table><thead><tr><th>ID</th><th>Applicant</th><th>Mobile</th><th>Loan Type</th><th>Amount</th><th>City</th><th>Status</th><th>Action</th></tr></thead>
        <tbody><c:forEach var="lead" items="${leads}">
            <tr><td>${lead.id}</td><td><c:out value="${lead.applicantName}"/></td><td><c:out value="${lead.mobile}"/></td>
            <td><c:out value="${lead.loanType}"/></td><td>${lead.requestedAmount}</td><td><c:out value="${lead.city}"/></td>
            <td><span class="pill"><c:out value="${lead.status}"/></span></td><td><a href="/leads/view/${lead.id}">View</a></td></tr>
        </c:forEach></tbody></table></c:if>
    </section>
</main></body></html>
