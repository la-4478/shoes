<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
   <%@ page import="java.sql.*" %>
   <%@ page import="java.net.URLDecoder" %>
<%@ include file="dbconn.jsp" %>
<%
String u_name = "", s_date = "", zipcode = "", addr = "", orderid="";

orderid = request.getParameter("orderid");
Cookie[] cookie = request.getCookies();
if (cookie != null) {
    for (Cookie cookies : cookie) {
        String name = cookies.getName();
        String value = URLDecoder.decode(cookies.getValue(), "utf-8");
        if (name.equals("Shopping_name")) u_name = value;
        else if (name.equals("Shopping_shoppingdate")) s_date = value;
        else if (name.equals("Shopping_zipCode")) zipcode = value;
        else if (name.equals("Shopping_address")) addr = value;
        else if (name.equals("Shopping_orderId")) orderid = value;
    }
}


if (orderid == null) {
    orderid = (String) session.getAttribute("orderId");
}

	PreparedStatement pstmt = null;
	try{
	String sql = "update cart set u_name=?, s_date=?, zipcode=?, addr=? where orderid=?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, u_name);
	pstmt.setString(2, s_date);
	pstmt.setString(3, zipcode);
	pstmt.setString(4, addr);
	pstmt.setString(5, orderid);
	pstmt.executeUpdate();
	pstmt.close();
	}catch(Exception e){
		e.printStackTrace();
	}finally{
		pstmt.close();
		conn.close();
	}
	response.sendRedirect("orderCofirmation.jsp");
	%>