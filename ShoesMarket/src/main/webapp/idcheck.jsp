<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ include file="dbconn.jsp" %>
    <%@ page import="java.util.*" %>
    <%@ page import="java.io.*" %>
    <%@ page import="java.sql.*" %>
<%
response.setCharacterEncoding("utf-8");
response.setContentType("text/html; charset=UTF-8");

String id = request.getParameter("id").trim();
System.out.println(id);

PreparedStatement pstmt = null;
try{
String sql = "select count(*) as result from usersign where id=?";
System.out.println(sql);
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, id);
ResultSet rs = pstmt.executeQuery();
System.out.println(id);
PrintWriter writer = response.getWriter();
while(rs.next()){
	int result = rs.getInt("result");
	if(result >= 1){
		writer.print("not_usable");
	}else{
		writer.print("usable");
	}
}
rs.close();
pstmt.close();
}catch(Exception e){
	e.printStackTrace();
}

%>