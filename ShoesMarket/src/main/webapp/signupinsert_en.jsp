<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ include file="dbconn.jsp" %>
    <%@ page import="java.util.*" %>
    <%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Insert title here</title>
</head>
<body>
<%
String id = request.getParameter("id");
String pw = request.getParameter("pw");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String address = request.getParameter("address");


PreparedStatement pstmt = null;
try{
String sql = "insert into user (id, pw, email, phone, address) values(?,?,?,?,?)";
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, id);
pstmt.setString(2, pw);
pstmt.setString(3, email);
pstmt.setString(4, phone);
pstmt.setString(5, address);
pstmt.executeUpdate();
pstmt.close();
conn.close();
}catch(Exception e){
	e.printStackTrace();
	}

response.sendRedirect("ad_shoesmarket_en.jsp");
%>
</body>
</html>