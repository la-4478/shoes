<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
<fmt:bundle basename="bundle.message">
<% 	String userId1 = (String) session.getAttribute("userId");
   	String name = (String) session.getAttribute("name");%>
<nav class="navbar bg-body-tertiary" style="border-bottom: 1px solid black;">

<div class="container-fluid">
   <a class="navbar-brand text-black" href="shoesmarket.jsp"><fmt:message key="ShoesMall"/></a>
  <ul class="nav justify-content-end">
  <%if (userId1 == null) {
		%>
<li class="nav-item">
  <a class="nav-link text-black" href="login.jsp"><fmt:message key="login"/></a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="signUp.jsp"><fmt:message key="signup"/></a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket.jsp">한국어</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket_en.jsp">Eng</a>
</li>
<%} else if(!"admin".equals(userId1)){ %>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket.jsp">한국어</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="shoesmarket_en.jsp">Eng</a>
</li>
<li>
<p class="nav-link text-black"><span><strong><%=name %>님 어서오세요</strong></span></p>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="mypage.jsp">마이페이지</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="logout.jsp">로그아웃</a>
</li>
<%} if("admin".equals(userId1)){ %>
<li>
<p class="nav-link text-black"><span><strong><%=name %>님 어서오세요</strong></span></p>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="mypage.jsp">관리자페이지</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="logout.jsp">로그아웃</a>
</li>
<%} %>
</ul>
</div>
</nav>
<ul class="nav justify-content-center bg-body-tertiary" style="border-bottom: 1px solid black;">
<li class="nav-item">
  <a class="nav-link text-black" href="shoesList.jsp"><fmt:message key="ShoesList"/></a>
</li>
<%if("admin".equals(userId1)){ %>
<li class="nav-item">
  <a class="nav-link text-black" href="cart.jsp">장바구니</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href="addShoes.jsp"><fmt:message key="New"/></a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href='<c:url value="/BoardListAction.do?pageNum=1"/>'> 상품후기 게시판</a>
</li>
<%}else if(!"admin".equals(userId1)){ %>
<li class="nav-item">
  <a class="nav-link text-black" href="cart.jsp">장바구니</a>
</li>
<li class="nav-item">
  <a class="nav-link text-black" href='<c:url value="/BoardListAction.do?pageNum=1"/>'> 상품후기 게시판</a>
</li>
<%} %>
</ul>
</fmt:bundle>
</body>
</html>