<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>DSA Loan Desk - Dashboard</title><link rel="stylesheet" href="<c:url value='/css/style.css'/>"></head>
<body>
<jsp:include page="fragments.jsp"/>
<main class="container">
    <section class="hero">
        <div>
            <p class="eyebrow">DIRECT SELLING AGENT PORTAL</p>
            <h1>Loan Lead Dashboard</h1>
            <p class="hero-sub">Track customer enquiries, follow-ups and application progress.</p>
        </div>
        <a class="button" href="/leads/new">Create new lead</a>
    </section>

    <section class="stats stats-4">
        <div class="stat"><span>Total leads</span><strong>${totalLeads}</strong></div>
        <div class="stat"><span>New</span><strong>${newLeads}</strong></div>
        <div class="stat"><span>In progress</span><strong>${inProgressLeads}</strong></div>
        <div class="stat"><span>Approved</span><strong>${approvedLeads}</strong></div>
    </section>

    <section class="panel">
        <div class="panel-head"><h2>Recently added leads</h2><a class="link" href="/leads">View all</a></div>
        <c:if test="${empty recentLeads}"><p>No leads added yet. Add your first lead.</p></c:if>
        <c:if test="${not empty recentLeads}">
        <table><thead><tr><th>APPLICANT</th><th>LOAN TYPE</th><th>AMOUNT</th><th>MOBILE</th><th>STATUS</th><th></th></tr></thead>
        <tbody><c:forEach var="lead" items="${recentLeads}">
            <tr><td><c:out value="${lead.applicantName}"/></td><td><c:out value="${lead.loanType}"/></td>
            <td><fmt:formatNumber value="${lead.requestedAmount}" pattern="#,##0.00"/></td>
            <td><c:out value="${lead.mobile}"/></td>
            <td><span class="pill"><c:out value="${lead.status}"/></span></td>
            <td><a class="link" href="/leads/view/${lead.id}">Details</a></td></tr>
        </c:forEach></tbody></table></c:if>
    </section>
</main></body></html>
