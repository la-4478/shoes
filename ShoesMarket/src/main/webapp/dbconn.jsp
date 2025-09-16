<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8" %>
<%@ page import="javax.sql.*"%> 
<%@ page import="javax.naming.*"%> 
<%@ page import="java.sql.*"%> 
<%
	Connection conn = null;	

	try {
		Context ctx = new InitialContext();
		 DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/shoesmarket");
		 conn = ds.getConnection();

		
	} catch (SQLException e) {
		e.printStackTrace();
	}
		
%>