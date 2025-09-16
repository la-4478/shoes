<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ page isELIgnored="true" %>
    <%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js">
</script>
<style>
*{ margin:0px; 
 padding:0px;}
div a{text-decoration: none; color:black; }
</style>
</head>
<body>
<div class="py-4 bg-secondary-subtle text-center">
<%!String welcome = "welcome to every Shoes Mall";
String tagline = "welcome shose market";%>
<div class="bg-body-teriary ">
	<div class="container-fluid py-5">
		<h1 class="jsiplay-5 fw-bold text-center"><%=welcome %></h1>
		<p class=" fs-4 text-center"><%=tagline %></p>
			<%@ page import="java.util.Date" %>
	</div>
</div>
	<%
		Date day = new java.util.Date();
		String am_pm;
		int hour = day.getHours();
		int minute = day.getMinutes();
		int second = day.getSeconds();
		if(hour / 12==0){
			am_pm = "오전";
		}else {
			am_pm = "오후";
			hour = hour -12;
		}
		String CT = am_pm+" "+hour+ "시 "+minute+"분 "+second+"초";
		out.println("현재 접속시간: "+CT+"\n");
	%>
</div>

</body>
</html>