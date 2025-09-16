<%@page import="org.apache.taglibs.standard.tag.common.fmt.ParseDateSupport"%>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="shoes.Shoes" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>장바구니</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<%
    String userId = (String) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
	
    ArrayList<Shoes> cartList = (ArrayList<Shoes>) session.getAttribute("cart");
    if (cartList == null) {
        cartList = new ArrayList<>();
        session.setAttribute("cartList", cartList);

    }
    int sum = 0;
    int totalquantity = 0;
%>
</head>
<body>
<%@ include file="menu.jsp" %>

<form action="orderprocess.jsp" method="post">
    <div class="container py-4">
        <div class="p-5 mb-4 bg-body-tertiary rounded-3">
            <h1 class="display-5 fw-bold">장바구니</h1>
            <p class="col-md-8 fs-4">Cart</p>
        </div>

        <div class="row mb-3">
            <div class="col text-start">
                <a href="deleteCart.jsp" class="btn btn-danger">전체 삭제</a>
            </div>
            <div class="col text-end">
                <input type="submit" class="btn btn-success" value="주문하기">
            </div>
        </div>

        <div>
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>신발</th>
                        <th>가격</th>
                        <th>수량</th>
                        <th>소계</th>
                        <th>비고</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (cartList.isEmpty()) {
                %>
                    <tr><td colspan="5" class="text-center">장바구니가 비어 있습니다.</td></tr>
                <%
                    } else {
                        for (Shoes shoe : cartList) {
                            int quantity = shoe.getQuantity();
                            int price = shoe.getS_price();
                            int total = price * quantity;
                            sum += total;
                            totalquantity += quantity;
                %>
                    <tr>
                        <td><%= shoe.getS_name() %></td>
                        <td><%= price %>원</td>
                        <td>
                            <input type="hidden" name="s_name" value="<%= shoe.getS_name() %>">
                            <input type="hidden" name="price" value="<%= price %>">
                            <input type="hidden" name="quantity" value="<%= quantity %>">
                            <div class="d-flex" style="gap: 5px;">
                                <input type="number" id="qty_<%= shoe.getS_name() %>" value="<%= quantity %>" min="1"
                                    class="form-control form-control-sm" style="width: 80px;">
                                <button type="button" class="btn btn-sm btn-outline-primary"
                                    onclick="updateQuantity('<%= shoe.getS_name() %>')">수정</button>
                            </div>
                        </td>
                        <td><%= total %>원</td>
                        <td>
                            <a href="removeCart.jsp?s_name=<%= shoe.getS_name() %>" class="badge text-bg-danger">삭제</a>
                        </td>
                    </tr>
                <%
                        }
                    }
                %>
                    <tr>
                        <th></th>
                        <th>총 수량</th>
                        <td><input type="hidden" name="totalquantity" value="<%= totalquantity %>"><%= totalquantity %></td>
                        <th>총액</th>
                        <td><input type="hidden" name="sum" value="<%= sum %>"><%= sum %>원</td>
                    </tr>
                </tbody>
            </table>

            <a href="shoesmarket.jsp" class="btn btn-secondary">&laquo; 쇼핑 계속하기</a>
        </div>
    </div>
</form>

<script>
function updateQuantity(shoeName) {
    const qty = document.getElementById('qty_' + shoeName).value;

    const form = document.createElement('form');
    form.method = 'POST';
    form.action = 'updateQuantity.jsp';

    const input1 = document.createElement('input');
    input1.type = 'hidden';
    input1.name = 's_name';
    input1.value = shoeName;

    const input2 = document.createElement('input');
    input2.type = 'hidden';
    input2.name = 'quantity';
    input2.value = qty;

    form.appendChild(input1);
    form.appendChild(input2);
    document.body.appendChild(form);
    form.submit();
}
</script>

<%@ include file="footer.jsp" %>
</body>
</html>
