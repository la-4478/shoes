<%@ page language="java" contentType="text/html; charset=utf-8"%>
<%@ page import="java.net.URLEncoder" %>

<%
Cookie cartId = new Cookie("Shopping_cartId", URLEncoder.encode(session.getId(), "utf-8"));
Cookie name = new Cookie("Shopping_name", URLEncoder.encode(request.getParameter("name"), "utf-8"));
Cookie shoppingdate = new Cookie("Shopping_shoppingdate", URLEncoder.encode(request.getParameter("shoppingdate"), "utf-8"));
Cookie zipCode = new Cookie("Shopping_zipCode", URLEncoder.encode(request.getParameter("zipCode"), "utf-8"));
Cookie address = new Cookie("Shopping_address", URLEncoder.encode(request.getParameter("address"), "utf-8"));

cartId.setMaxAge(24 * 60 * 60);
name.setMaxAge(24 * 60 * 60);
shoppingdate.setMaxAge(24 * 60 * 60);
zipCode.setMaxAge(24 * 60 * 60);
address.setMaxAge(24 * 60 * 60);

response.addCookie(cartId);
response.addCookie(name);
response.addCookie(shoppingdate);
response.addCookie(zipCode);
response.addCookie(address);

session.setAttribute("Shopping_name", request.getParameter("name"));
session.setAttribute("Shopping_zipCode", request.getParameter("zipCode"));
session.setAttribute("Shopping_address", request.getParameter("address"));
session.setAttribute("Shopping_shoppingdate", request.getParameter("shoppingdate"));
session.setAttribute("Shopping_cartId", session.getId());

System.out.println(">>> cartId: " + request.getParameter("cartId"));
%>
<%response.sendRedirect("orderprocess2.jsp"); %>
