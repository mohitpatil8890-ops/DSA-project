<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Lead Details</title><link rel="stylesheet" href="/css/style.css"></head>
<body><jsp:include page="fragments.jsp"/>
<main class="container narrow"><p class="eyebrow">CUSTOMER PIPELINE</p><h1>Lead Details</h1>
<section class="panel details">
    <div><span>Applicant</span><strong><c:out value="${lead.applicantName}" /></strong></div>
    <div><span>Email</span><strong><c:out value="${lead.email}" /></strong></div>
    <div><span>Mobile</span><strong><c:out value="${lead.mobile}" /></strong></div>
    <div><span>Loan Type</span><strong><c:out value="${lead.loanType}" /></strong></div>
    <div><span>Requested Amount</span><strong>${lead.requestedAmount}</strong></div>
    <div><span>City</span><strong><c:out value="${lead.city}" /></strong></div>
    <div><span>Employment</span><strong><c:out value="${lead.employmentType}" /></strong></div>
    <div><span>DSA Name</span><strong><c:out value="${lead.dsaName}" /></strong></div>
    <div><span>Status</span><strong><c:out value="${lead.status}" /></strong></div>
    <div class="full"><span>Remarks</span><strong><c:out value="${lead.remarks}" default="—"/></strong></div>
</section>
<section class="panel"><h2>Update Lead Status</h2>
<form action="/leads/status/${lead.id}" method="post" class="form-grid">
    <label>Status<select name="status">
        <option>NEW</option><option>CONTACTED</option><option>IN_PROGRESS</option><option>DOCUMENTS_PENDING</option><option>APPROVED</option><option>REJECTED</option><option>DISBURSED</option>
    </select></label>
    <label>Remarks<input name="remarks" value="<c:out value='${lead.remarks}'/>"></label>
    <div class="full"><button class="button" type="submit">Update Status</button></div>
</form></section>
<div class="actions"><a class="button secondary" href="/leads">Back to Leads</a>
<form action="/leads/delete/${lead.id}" method="post" onsubmit="return confirm('Delete this lead?')"><button class="button danger" type="submit">Delete Lead</button></form></div>
</main></body></html>
