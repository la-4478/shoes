<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>회원가입</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
    <script type="text/javascript" src="resources/js/register.js"></script>
<style>
div.la{margin:20px;}
</style>
</head>
<body>
<%@ include file="menu_en.jsp" %>
<fmt:setLocale value='<%=request.getParameter("language") %>'/>
<fmt:bundle basename="bundle.message_en">
<form name="register" action="signupinsert.jsp">
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="id" class="col-form-label" name="id" id="id"><fmt:message key="id"/> </label>
  <input type="button" value='<fmt:message key="check"/>' onclick="IDcheck()"/>
</div>
<div class="col-auto">
  <input type="text" id="id" name="id" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="Password" class="col-form-label"><fmt:message key="pw"/> </label>
</div>
<div class="col-auto">
  <input type="password" id="pw" name="pw" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="email" class="col-form-label"><fmt:message key="email"/> </label>
</div>
<div class="col-auto">
  <input type="text" id="email" name="email" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="phone" class="col-form-label"><fmt:message key="phone"/></label>
</div>
<div class="col-auto">
  <input type="text" id="phone" name="phone" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="text" class="col-form-label"><fmt:message key="addr"/></label>
</div>
<div class="col-auto">
  <input type="text" id="address" name="address" class="form-control" aria-describedby="passwordHelpInline">
</div>
<div class="col-auto">
  <span id="passwordHelpInline" class="form-text">
  </span>
</div>
</div>
<input type="button" value='<fmt:message key="signup"/>' onclick="CheckAddRegister()">
</form>
<%@ include file="footer_en.jsp" %>
</fmt:bundle>
</body>
</html>