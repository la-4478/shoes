<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="shoes.Shoes" %>
<%@ page import="shoes.ShoesRepository" %>
<%@ page import="java.net.URLDecoder" %>
<%@ page import="java.lang.*" %>
<%
	String[] shoename = (String[]) session.getAttribute("shoes");
	String[] quantityStr = (String[]) session.getAttribute("quantity");
	String[] priceStr = (String[]) session.getAttribute("price");
	String t_quantity = (String) session.getAttribute("t_quantity");
	String t_price = (String) session.getAttribute("t_price");
	String orderid = (String) session.getAttribute("orderId");
    // 세션에서 주문 정보 가져오기
    String shopping_cartId = (String) session.getAttribute("Shopping_cartId");
    String shopping_name = (String) session.getAttribute("Shopping_name");
    String shopping_shoppingdate = (String) session.getAttribute("Shopping_shoppingdate");
    String shopping_zipCode = (String) session.getAttribute("Shopping_zipCode");
    String shopping_address = (String) session.getAttribute("Shopping_address");

    // null 체크 및 기본값 처리
    if(shopping_cartId == null) shopping_cartId = "";
    if(shopping_name == null) shopping_name = "";
    if(shopping_shoppingdate == null) shopping_shoppingdate = "";
    if(shopping_zipCode == null) shopping_zipCode = "";
    if(shopping_address == null) shopping_address = "";

    // 이름 없으면 에러 메시지 출력 후 종료 (예시)
    if(shopping_name.isEmpty()) {
        out.println("<p>사용자 정보가 없습니다. 다시 주문을 시작해 주세요.</p>");
        return;
    }

%>
<!DOCTYPE html>
<html>
<head>
    <title>주문 정보</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<%@ include file="menu.jsp" %>

<div class="container py-4">
    <div class="p-5 mb-4 bg-body-tertiary rounded-3">
        <div class="container-fluid py-5">
            <h1 class="display-5 fw-bold">주문 정보</h1>
            <p class="col-md-8 fs-4">Order Info</p>
        </div>
    </div>

    <div class="row align-items-md-stretch alert alert-info">
        <div class="text-center">
            <h1>영수증</h1>
            주문번호 : <%= orderid%>
        </div>
        <div class="row justify-content-between">
            <div class="col-4" align="left">
            	
                <strong>배송 주소</strong><br />
                성명 : <%= shopping_name %><br />
                우편번호 : <%= shopping_zipCode %><br />
                주소 : <%= shopping_address %><br />
            </div>
            <div class="col-4" align="right">
                <p><em>배송일 : <%= shopping_shoppingdate %></em></p>
            </div>
        </div>

        <div class="py-5">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th class="text-center">신발</th>
                        <th class="text-center">개수</th>
                        <th class="text-center">가격</th>
                        <th class="text-center">소계</th>
                    </tr>
                </thead>
                <tbody>
<%
//     int sum = 0;
//     PreparedStatement pstmt = null;
//     ResultSet rs = null;

//     try {
//         String sql = "SELECT s_name, quantity, price FROM cart WHERE u_name = ?";
//         pstmt = conn.prepareStatement(sql);
//         pstmt.setString(1, shopping_name);
//         rs = pstmt.executeQuery();

//         while(rs.next()) {
//             String s_name = rs.getString("s_name");
//             int quantity = rs.getInt("quantity");
//             int price = rs.getInt("price");
//             int total = price * quantity;
//             sum += total;
int sum=0;
for(int i=0; i < shoename.length; i++){
	String shoe = shoename[i];
	int quan = Integer.parseInt(quantityStr[i]);
	int pri = Integer.parseInt(priceStr[i]);
	int total= quan * pri;
	sum += total;

%>
<!--                     <tr> -->
<%--                         <td class="text-center"><%= s_name %></td> --%>
<%--                         <td class="text-center"><%= quantity %></td> --%>
<%--                         <td class="text-center"><%= price %>원</td> --%>
<%--                         <td class="text-center"><%= total %>원</td> --%>
<!--                     </tr> -->
<tr>
<td class="text-center"><em><%= shoe %></em></td>
<td class="text-center"><em><%= quan %></em></td>
<td class="text-center"><em><%= pri %></em></td>
<td class="text-center"><em><%=total %>원</em></td>
</tr>
<%
        }
//     } catch(Exception e) {
//         e.printStackTrace();
//     } finally {
//         if(rs != null) try { rs.close(); } catch(Exception e) {}
//         if(pstmt != null) try { pstmt.close(); } catch(Exception e) {}
//     }
%>
                    <tr>
                        <td></td>
                        <td></td>
                        <td class="text-end"><strong>총액:</strong></td>
                        <td class="text-center"><strong><%= sum %>원</strong></td>
                    </tr>
                </tbody>
            </table>

            <div class="text-end">
                <a href="shoppinginfo.jsp?cartId=<%= shopping_cartId %>" class="btn btn-secondary">이전</a>
                <a href="thankCustomer.jsp" class="btn btn-success">확인</a>
                <a href="checkOutCancelled.jsp" class="btn btn-danger">취소</a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
</body>
</html>
