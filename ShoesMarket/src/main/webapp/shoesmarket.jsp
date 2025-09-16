<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ page isELIgnored="true" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>신발 샵</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<style>
*{ margin:0px; 
 padding:0px;}
div a{text-decoration: none;}
</style>
</head>
<body>
	<%@ include file="menu.jsp" %>
	<%@ include file="shoes.jsp" %>
	<%@ include file="content.jsp" %>
	<%@ include file="footer.jsp" %>
</body>
</html>