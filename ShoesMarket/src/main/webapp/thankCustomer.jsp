<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html>
<head>
<title>주문완료</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<%
	String shopping_cartId="";
	String shopping_name="";
	String shopping_shoppingdate="";
	String shopping_zipCode="";
	String shopping_address="";
	
	Cookie[] cookies=request.getCookies();
	if(cookies != null){
		for(int i=0; i<cookies.length; i++){
			Cookie cookie = cookies[i];
			String n = cookie.getName();
			if(n.equals("Shopping_cartId"))
				shopping_cartId = URLDecoder.decode(cookie.getValue(), "utf-8");
			if(n.equals("Shopping_shoppingdate"))
				shopping_shoppingdate = URLDecoder.decode(cookie.getValue(), "utf-8");
		}
	}
%>
<%@ include file="out_menu.jsp" %>
<div class="container py-4">
<div class="p-5 mb-4 bg-body-teriary rounded-3">
	<div class="container-fluid py-5">
		<h1 class="display-5 fw-bold">주문 완료</h1>
		<p class="col-md-8 fs-4">Order Completed</p>
		<div class="row align-tiems-md-stretch">
	<h2 class="alert alert-danger">주문 해주셔서 감사합니다</h2>
	<p> 주문은<%out.println(shopping_shoppingdate); %>에 배송될 예정입니다!
	<p> 주문번호 : <%out.println(shopping_cartId); %>
	<div class="container">
	<p><a href="shoesmarket.jsp" class="btn btn-secondary"> &laquo; 메인 홈페이지</a>
	<p><a href="shoesList.jsp" class="btn btn-secondary"> &laquo; 신발 목록</a>
</div>
</div>
	</div>
</div>
</div>



<%@ include file="footer.jsp" %>
</body>
</html>
<%	
	for(int i=0; i < cookies.length; i++){
	Cookie cookie = cookies[i];
	String n = cookie.getName();
	if(n.equals("Shopping_cartId"))
		cookie.setMaxAge(0);
	if(n.equals("Shopping_name"))
		cookie.setMaxAge(0);
	if(n.equals("Shopping_shoppingdate"))
		cookie.setMaxAge(0);
	if(n.equals("Shopping_zipCode"))
		cookie.setMaxAge(0);
	if(n.equals("Shopping_address"))
		cookie.setMaxAge(0);
	
	response.addCookie(cookie);
	}
	%>