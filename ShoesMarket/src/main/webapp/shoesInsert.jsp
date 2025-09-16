<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ include file="dbconn.jsp" %>
   	<%@ page import="java.util.*" %>
    <%@ page import="java.io.*" %>
    <%@ page import="com.oreilly.servlet.*" %>
    <%@ page import="com.oreilly.servlet.multipart.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Insert title here</title>
</head>
<body>
<%
MultipartRequest multi = new MultipartRequest
(request, "C:\\upload", 5*1024*1024, "utf-8");
String s_num = multi.getParameter("s_num");
String s_name = multi.getParameter("s_name");
String s_maker = multi.getParameter("s_maker");
String s_price = multi.getParameter("s_price");
String s_description = multi.getParameter("s_description");
String s_inventory = multi.getParameter("s_inventory");
File file=multi.getFile("s_filename");
String s_filename="";

if(file!=null){
	s_filename=multi.getFilesystemName("s_filename");
}
PreparedStatement pstmt = null;
try{
String sql = "insert into shoes (s_num, s_name, s_maker, s_price, s_description, s_inventory, s_filename) values(?,?,?,?,?,?,?)";
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, s_num);
pstmt.setString(2, s_name);
pstmt.setString(3, s_maker);
pstmt.setString(4, s_price);
pstmt.setString(5, s_description);
pstmt.setString(6, s_inventory);
pstmt.setString(7, s_filename);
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