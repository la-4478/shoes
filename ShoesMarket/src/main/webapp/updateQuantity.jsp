<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="shoes.Shoes" %>
<%@ include file="dbconn.jsp" %>

<%
    String userId = (String) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String shoeName = request.getParameter("s_name");
    String quantityStr = request.getParameter("quantity");

    if (shoeName == null || quantityStr == null) {
        response.sendRedirect("cart.jsp");
        return;
    }

    int quantity = 1;
    try {
        quantity = Integer.parseInt(quantityStr);
        if (quantity < 1) quantity = 1;
    } catch(Exception e) {
        quantity = 1;
    }

    // DB에서 재고 조회
    int stock = 0;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        String sql = "SELECT s_inventory FROM shoes WHERE s_name = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, shoeName);
        rs = pstmt.executeQuery();
        if (rs.next()) {
            stock = rs.getInt("s_inventory");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }

    if (quantity > stock) {
%>
<script>
    alert("재고보다 많은 수량은 입력할 수 없습니다.");
    history.back();
</script>
<%
        return;
    }

    // 세션에서 장바구니 가져오기
    ArrayList<Shoes> cart = (ArrayList<Shoes>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
        session.setAttribute("cart", cart);
    }

    boolean found = false;
    for (Shoes shoe : cart) {
        if (shoe.getS_name().equals(shoeName)) {
            shoe.setQuantity(quantity);
            found = true;
            break;
        }
    }

    // 만약 신발이 없으면 무시 혹은 추가 가능 (필요하면 구현)

    session.setAttribute("cart", cart);

    response.sendRedirect("cart.jsp");
%>
