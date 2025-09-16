<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8" isELIgnored="true"%>
    <%@ page import = "shoes.Shoes" %>
    <%@ page import = "shoes.ShoesRepository" %>

    
    <%
    	String id = request.getParameter("cartId");
    if(id == null || id.trim().equals("")){
    	response.sendRedirect("cart.jsp");
    	return;
    }
    session.invalidate();
    response.sendRedirect("cart.jsp");
    %>
