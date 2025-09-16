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
PreparedStatement pstmt = null;
try{
String sql = "delete from shoes where s_name=?";
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, id);
pstmt.executeUpdate();
pstmt.close();
conn.close();
}catch(Exception e){
	e.printStackTrace();
	}
response.sendRedirect("ad_shoesmarket.jsp");
%>

</body>
</html>