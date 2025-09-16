<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page import="java.util.ArrayList" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>    
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>신발 목록</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<style>
</style>
</head>
<body>
<%@ include file="menu_en.jsp" %>
<fmt:setLocale value='<%=request.getParameter("language") %>'/>
<fmt:bundle basename="bundle.message_en">
<div class="bg-body-teriary text-center text-bg-success p-3">
	<div class="container-fluid py-5">
		<h1 class="jsiplay-5 fw-bold"><fmt:message key="ShoesList"/></h1>
		<p class=" fs-4">Shoes List</p>
	</div>
</div>
<div>
<div class="row align-items-md-stretch text-center bg-dark-subtle" >
	<div class="col-md-12"  style="display:inline-block;">
	<div class="h-100 p-5">
	<div class="container text-center">
	 <%@ include file="dbconn.jsp" %>
 <%
 PreparedStatement pstmt = null;
 ResultSet rs = null;

 String sql = "select * from shoes";
 pstmt = conn.prepareStatement(sql);
 rs = pstmt.executeQuery();
 while (rs.next()) {
 %>
     	<div class="col-md-4" style="width: auto;">
       		<div class="h-100 p-2">
       		<div class="container">
       		<div class="col p-3">
       			<img src="/images/<%=rs.getString("s_filename")%>" style="width: 250; height:350;" />		
				<h5><b><%=rs.getString("s_name")%></b></h5>
				<p><%=rs.getString("s_maker")%>
				<br>
				<p> <%=rs.getString("s_description")%>
				<p><%=rs.getString("s_price")%>원
				<p><a href="shoesInfo.jsp?id=<%=rs.getString("s_name")%>" class="btn btn-secondary" role="button"> 상세 정보 &raquo;</a>
				</div>
				</div>	
		</div>			
		<%
					}
					if (rs != null)
					rs.close();
					if (pstmt != null)
					pstmt.close();
					if (conn != null)
					conn.close();
					%>
</div>
</div>
</div>
</div>
</div>
</div>
<%@ include file="footer_en.jsp" %>
</fmt:bundle>
</body>
</html>