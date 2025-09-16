<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ include file="dbconn.jsp" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>배송 정보</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<script src="resources/js/shoppinginfo.js"></script>
<style type="text/css">
*{margin:0; padding:0;}
</style>
</head>
<body>
<%@ include file="menu.jsp" %>
<div class="container py-4">


<div class="p-5 mb-4 bg-body-teriary rounded-3">
	<div class="container-fluid py-5">
	<h1 class="display-4 fw-bold">배송 정보</h1>
	<p class="col-md-8 fs-4">Shopping Info</p>
	</div>
</div>
<%
	String id = (String) session.getAttribute("userId");
	String name = "";
	String addr = "";
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	try{
		String sql = "select * from usersign where id=?";
		pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, id);
		rs = pstmt.executeQuery();
		if(rs.next()){
			name = rs.getString("name_id");
			addr = rs.getString("address");
			
		}
	}catch(Exception e){
		e.printStackTrace();
	}finally{
		if(rs != null)rs.close();
		if(pstmt != null) pstmt.close();
	}
		
%>
<div class="row align-items-md-stretch">
<form name ="shopping" action = "processShoppingInfo.jsp" method="post">
<input type="hidden" name="cartId" value="<%=id %>">
<input type="hidden" name="orderid" value="<%=session.getAttribute("orderId") %>">
<div class="mb-3 row">
<label class="col-sm-2">성명</label>
<div class="col-sm-3">
<input type="text" id="name" name="name" class="form-control" value="<%= name %>">
</div>
</div>
<div class="mb-3 row">
<label class="col-sm-2">배송일</label>
<div class="col-sm-3">
<input type="text" id="shoppingdate" name="shoppingdate" class="form-control">(yyyy/mm/dd)
</div>
</div>
<div class="mb-3 row">
<label class="col-sm-2">우편번호</label>
<div class="col-sm-3">
<input type="text" id="zipCode" name="zipCode" class="form-control">
</div>
</div>
<div class="mb-3 row">
<label class="col-sm-2">주소</label>
<div class="col-sm-3">
<input type="text" id="address" name="address" class="form-control" value="<%= addr%>">
</div>
</div>
<%
	%>
<div class="mb-3 row">
	<div class="col-sm-offset-2 col-sm-10">
		<a href="cart.jsp?cartId=<%=request.getParameter("cartId")%>" class="btn btn-secondary"
		role="button"> 이전</a>
		<input type="button" class="btn btn-primary" value="주문하기" onclick="Checkshopping()" >
		<a href="checkOutCancelled.jsp" class="btn btn-secondary" role="button">취소</a>
	</div>
</div>
</form>
</div>
</div>
<jsp:include page="footer.jsp"/>
</body>
</html>