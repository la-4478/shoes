<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Insert title here</title>
<style>
*{color:black;}
</style>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<fmt:setLocale value='<%=request.getParameter("language") %>'/>
<fmt:bundle basename="bundle.message_en">
<nav class="navbar bg-body-tertiary">
<div class="container-fluid">
   <a class="navbar-brand text-black" href="shoesmarket_en.jsp"><fmt:message key="ShoesMall"/></a>
  <ul class="nav justify-content-end">
<li class="nav-item">
  <a class="nav-link text-black" href="security01.jsp"><fmt:message key="login"/></a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="signUp_en.jsp"><fmt:message key="signup"/></a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket.jsp">한국어</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket_en.jsp">Eng</a>
</li>
</ul>
</div>
</nav>
<ul class="nav justify-content-center bg-body-tertiary">
<li class="nav-item">
  <a class="nav-link text-black" href="shoesList_en.jsp"><fmt:message key="ShoesList"/></a>
</li>
</ul>
</fmt:bundle>
</body>
</html>