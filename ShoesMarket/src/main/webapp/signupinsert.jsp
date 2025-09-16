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
String name = request.getParameter("name");
String id = request.getParameter("id");
String pw = request.getParameter("pw");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String address = request.getParameter("address");

PreparedStatement pstmt = null;
try{
String sql = "insert into usersign (name_id, id, pw, email, phone, address) values(?,?,?,?,?,?)";
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, name);
pstmt.setString(2, id);
pstmt.setString(3, pw);
pstmt.setString(4, email);
pstmt.setString(5, phone);
pstmt.setString(6, address);
pstmt.executeUpdate();
pstmt.close();
conn.close();
}catch(Exception e){
	e.printStackTrace();
	}
%>
<script>
	alert("'<%=name%>'회원님 회원가입 완료 되었습니다");
	location.href = "shoesmarket.jsp";
</script>

</body>
</html>