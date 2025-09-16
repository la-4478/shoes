<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
        <%@ page errorPage="exceptionNoShoesname.jsp" %>
        <%@ include file="dbconn.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>신발 정보</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js">
</script>
<script>
	function addToCart(){
		<%
		String userId = (String) session.getAttribute("userId");
		if (userId == null) {
		%>
			alert("로그인이 필요합니다.");
			location.href = "login.jsp";
			return false;
		<%
		} else {
		%>
		if(confirm("신발을 장바구니에 추가하시겠습니까?")){
			document.addForm.submit();
			return true;
		}else{
			return false;
		}
		<%}%>
	}
</script>
<style>
*{border:0; padding:0;}
</style>
</head>
<body>
<%
String s_name = request.getParameter("id");

PreparedStatement pstmt = null;
ResultSet rs = null;
try{
String sql = "select * from shoes where s_name=?";
pstmt = conn.prepareStatement(sql);
pstmt.setString(1, s_name);
rs = pstmt.executeQuery();
while (rs.next()) {
%>
<%@ include file="menu.jsp" %>

<div class="container py-4">
	<div class="container-fluid py-5">
	<h1 class="display-5 fw-bold">신발 정보</h1>
	<p class="col-md-8 fs-4">ShoesInfo</p>
	</div>
</div>
<div class="row align-items-md-stretch">
	<div class="col-md-12 text-center">
	<img src="/images/<%=rs.getString("s_filename")%>" style="width:250px; height:250px">
	<h3><%=rs.getString("s_name") %></h3>
	<p> <%=rs.getString("s_description") %></p>
	<p> 메이커 : <%=rs.getString("s_maker") %></p>
	<p> 가격 : <%=rs.getString("s_price")%>원</p>
	<p> 재고 : <%=rs.getString("s_inventory") %>켤레</p>
	<form name ="addForm" action="addcart.jsp?id=<%=rs.getString("s_name") %>" method="post">
	<input type="hidden" name="s_name" value="<%=rs.getString("s_name") %>">
	<%if(!"admin".equals(userId)){ %>
	<button type="button" class="btn btn-info" onclick="addToCart()" >장바구니 &raquo;</button>
	</form>
	<a href="shoesList.jsp" class="btn bg-secondary">상품 목록 &raquo;</a>
	<%}else if(userId == null){ %>
	<a href="shoesList.jsp" class="btn bg-secondary">상품 목록 &raquo;</a>
	<%} 
	if("admin".equals(userId)){ %>
	<a href="ad_shoesList.jsp" class="btn bg-secondary">상품 목록 &raquo;</a>
	<a href="updateShoes.jsp?id=<%=rs.getString("s_name")%>" class="btn bg-secondary">신발 수정 &raquo;</a>
	<form name ="delete1" action="deleteshoes.jsp?id=<%=rs.getString("s_name") %>" method="post">
	<button type="button" class="btn bg-warning-subtle" onclick="deleteToCart()">상품 삭제 &raquo;</button>
	</form>
	<%
}
}
}catch(Exception e){
	e.printStackTrace();
	}finally{
		if (rs != null)
		rs.close();
		if (pstmt != null)
		pstmt.close();
		if (conn != null)
		conn.close();
	}
		%>
	</div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>