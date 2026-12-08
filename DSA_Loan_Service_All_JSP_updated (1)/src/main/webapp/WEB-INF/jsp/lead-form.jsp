<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Add Loan Lead</title><link rel="stylesheet" href="/css/style.css"></head>
<body><jsp:include page="fragments.jsp"/>
<main class="container narrow"><p class="eyebrow">CUSTOMER PIPELINE</p><h1>Add Loan Lead</h1>
<form:form class="panel form-grid" action="/leads" method="post" modelAttribute="lead">
    <label>Applicant Name<form:input path="applicantName" placeholder="Enter full name"/><form:errors path="applicantName" cssClass="error"/></label>
    <label>Email<form:input path="email" type="email" placeholder="name@example.com"/><form:errors path="email" cssClass="error"/></label>
    <label>Mobile<form:input path="mobile" placeholder="10-digit mobile number"/><form:errors path="mobile" cssClass="error"/></label>
    <label>Loan Type<form:select path="loanType"><form:option value="" label="Select loan type"/><form:option value="Personal Loan"/><form:option value="Home Loan"/><form:option value="Business Loan"/><form:option value="Car Loan"/><form:option value="Education Loan"/></form:select><form:errors path="loanType" cssClass="error"/></label>
    <label>Requested Amount<form:input path="requestedAmount" type="number" placeholder="Minimum 10000"/><form:errors path="requestedAmount" cssClass="error"/></label>
    <label>City<form:input path="city" placeholder="Enter city"/><form:errors path="city" cssClass="error"/></label>
    <label>Employment Type<form:select path="employmentType"><form:option value="" label="Select employment type"/><form:option value="Salaried"/><form:option value="Self Employed"/><form:option value="Business Owner"/></form:select><form:errors path="employmentType" cssClass="error"/></label>
    <label>DSA Name<form:input path="dsaName" placeholder="Enter DSA name"/><form:errors path="dsaName" cssClass="error"/></label>
    <label class="full">Remarks<form:textarea path="remarks" rows="3" placeholder="Optional remarks"/></label>
    <div class="full actions"><button class="button" type="submit">Save Lead</button><a class="button secondary" href="/leads">Cancel</a></div>
</form:form></main></body></html>
