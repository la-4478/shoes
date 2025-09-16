<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="shoes.Shoes" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>

<%
    String s_name = request.getParameter("s_name");
    String username = (String) session.getAttribute("name");

    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (s_name == null || s_name.trim().equals("")) {
        response.sendRedirect("shoesmarket.jsp");
        return;
    }

    // 세션에서 장바구니 리스트 가져오기 (없으면 새로 생성)
    ArrayList<Shoes> cart = (ArrayList<Shoes>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<Shoes>();
    }

    // DB에서 신발 정보 가져오기 (가격 등)
    Shoes newShoe = null;
    try {
        String sql = "SELECT s_name, s_maker, s_price, s_description, s_filename FROM shoes WHERE s_name = ?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, s_name);
        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
            newShoe = new Shoes();
            newShoe.setS_name(rs.getString("s_name"));
            newShoe.setS_maker(rs.getString("s_maker"));
            newShoe.setS_price(rs.getInt("s_price"));
            newShoe.setS_description(rs.getString("s_description"));
            newShoe.setS_filename(rs.getString("s_filename"));
            newShoe.setQuantity(1);
        }
        rs.close();
        pstmt.close();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }

    if (newShoe != null) {
        boolean found = false;
        // 이미 장바구니에 있으면 수량 증가
        for (Shoes shoe : cart) {
            if (shoe.getS_name().equals(newShoe.getS_name())) {
                shoe.setQuantity(shoe.getQuantity() + 1);
                found = true;
                break;
            }
        }
        if (!found) {
            cart.add(newShoe);
        }
        session.setAttribute("cart", cart);
    }

    response.sendRedirect("cart.jsp");
%>
