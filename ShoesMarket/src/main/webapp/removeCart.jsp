<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="shoes.Shoes" %>

<%
    request.setCharacterEncoding("utf-8");

    String s_name = request.getParameter("s_name");

    if (s_name == null || s_name.trim().equals("")) {
        response.sendRedirect("cart.jsp");
        return;
    }

    ArrayList<Shoes> cartList = (ArrayList<Shoes>) session.getAttribute("cart");

    if (cartList != null) {
        for (int i = cartList.size() - 1; i >= 0; i--) {
            if (cartList.get(i).getS_name().equals(s_name)) {
                cartList.remove(i); // 해당 상품 제거
                break;
            }
        }
        session.setAttribute("cart", cartList); // 갱신된 장바구니 저장
    }

    response.sendRedirect("cart.jsp"); // 장바구니 페이지로 이동
%>
