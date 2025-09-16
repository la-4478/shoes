<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
   <%@ page import="java.sql.*" %>
   <%@ page import="java.util.UUID" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ include file="dbconn.jsp" %>
<%
String cartId = session.getId();
session.setAttribute("cartId", cartId);
String username = (String)session.getAttribute("name");
String id = (String)session.getAttribute("userId");
String[] s_name = request.getParameterValues("s_name");
String[] price = request.getParameterValues("price");
String[] quantity = request.getParameterValues("quantity");
String t_quantity = request.getParameter("totalquantity");
String t_price = request.getParameter("sum");
String s_info = "배송완료";

String orderid = "ORD" + new SimpleDateFormat("yyyyMMdd").format(new java.util.Date())
+ "-" + UUID.randomUUID().toString().substring(0, 8).replaceAll("\\-", "");

String sql = "insert into cart(orderid, s_name, quantity, price, t_quantity, t_price) values(?,?,?,?,?,?)";
	try(PreparedStatement pstmt = conn.prepareStatement(sql)){
		if(s_name != null && price != null && quantity != null){
			for(int i=0; i<s_name.length; i++){
	pstmt.setString(1, orderid);
	pstmt.setString(2, s_name[i]);
	pstmt.setString(3, quantity[i]);
	pstmt.setString(4, price[i]);
	pstmt.setString(5, t_quantity);
	pstmt.setString(6, t_price);
	pstmt.executeUpdate();
			}
		}		
	}		session.setAttribute("orderId", orderid);
	
	if (s_name != null) {
		try {
			for (int i = 0; i < s_name.length; i++) {
				int quan = Integer.parseInt(quantity[i]);
				String sql1 = "UPDATE shoes SET s_inventory = s_inventory - ? WHERE s_name = ? AND s_inventory >= ?";
				
				try (PreparedStatement pstmt = conn.prepareStatement(sql1)) {
					pstmt.setInt(1, quan);
					pstmt.setString(2, s_name[i]);
					pstmt.setInt(3, quan);

					int result = pstmt.executeUpdate();

					if (result > 0) {
						out.println(s_name[i] + "의 재고가 감소되었습니다.");
					} else {
						out.println(s_name[i] + "의 재고가 부족합니다.");
					}
				}
			}
			String insert = "INSERT INTO delivery (s_name, name_id, id, s_info) VALUES (?, ?, ?, ?)";
			try (PreparedStatement pstmt = conn.prepareStatement(insert)) {
			    for (int i = 0; i < s_name.length; i++) {
			        pstmt.setString(1, s_name[i]);
			        pstmt.setString(2, username);
			        pstmt.setString(3, id);
			        pstmt.setString(4, s_info);
			        pstmt.executeUpdate();
			    }
			}
			session.setAttribute("shoes", s_name);
			session.setAttribute("quantity", quantity);
			session.setAttribute("price", price);
			session.setAttribute("t_quantity", t_quantity);
			session.setAttribute("t_price", t_price);
			

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			if (conn != null) try { conn.close(); } catch (Exception e) { e.printStackTrace(); }
		}
	}
	response.sendRedirect("shoppinginfo.jsp?cartId=" + cartId);
	%>