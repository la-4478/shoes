<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page import="java.util.ArrayList" %>
    <%@ page import="shoes.Shoes" %>
    <%@ page import="java.sql.*" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<style>
</style>
</head>
<body>
<div class="row align-items-md-stretch text-center bg-dark-subtle">
	<div class="col-md-12">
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
  <div class="row align-items-start" style="display:inline-block;">
    <div class="col p-3" style="width: auto;">
       			<img src="/images/<%=rs.getString("s_filename")%>" style="width: 250px; height:250px" />		
				<h5><b><%=rs.getString("s_name")%></b></h5>
				<p><%=rs.getString("s_maker")%>
				<br>
				<p> <%=rs.getString("s_description")%>
				<p><%=rs.getString("s_price")%>원
				<p><a href="shoesInfo.jsp?id=<%=rs.getString("s_name")%>" class="btn btn-secondary" role="button"> 상세 정보 &raquo;</a>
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
</body>
</html>