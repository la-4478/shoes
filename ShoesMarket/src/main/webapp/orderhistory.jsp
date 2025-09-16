<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ include file="dbconn.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<title>주문내역</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<style>
  html, body {
    height: 100%;
    margin: 0;
  }
  .container-flex {
    display: flex;
    min-height: 100vh; /* 화면 전체 높이 */
  }
  .sidebar {
    width: 17%;
    border-right: 1px solid black;
    padding: 20px;
    box-sizing: border-box;
  }
.content {
  flex-grow: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  padding-top: 200px; /* 20cm 띄우기 */
  padding-left: 20px;
  padding-right: 20px;
  background-color: #f8f9fa;
  box-sizing: border-box;
  flex-direction: column; /* 세로 정렬도 편하게 */
}
  .order-details {
    background: white;
    padding: 30px 40px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    width: 500px;
    text-align: center;
  }
  .order-details p {
    margin: 10px 0;
  }
</style>
</head>
<body>

<%@ include file="menu.jsp" %>

<div class="container-flex">
  <div class="sidebar">
    <ul class="nav flex-column">
      <li class="nav-item">
<a class="nav-link " style="width:150%;" href="orderhawkin.jsp">주문 내역</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="delivery.jsp">상품후기 작성</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="infohawkin.jsp">회원 정보</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="edithawkin.jsp">회원정보 수정</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="memberdelete.jsp">회원탈퇴</a>
      </li>
    </ul>
  </div>

  <div class="content">
    <%
    	String password = request.getParameter("password");
    	String orderid = null;
    	String username = null;
        PreparedStatement pstmt1 = null;
        PreparedStatement pstmt2 = null;
        ResultSet userrs = null;
        ResultSet cartrs = null;
        
    if(password != null && !password.trim().equals("")){
    	try{
    		String sql = "select * from usersign where pw =?";
    		pstmt1 = conn.prepareStatement(sql);
    		pstmt1.setString(1, password);
    		userrs = pstmt1.executeQuery();
    		
    		if(userrs.next()){
    			username = userrs.getString("name_id");
    		String sql2 = "select * from cart where u_name=?";
            pstmt2 = conn.prepareStatement(sql2);
            pstmt2.setString(1, username);
    		cartrs = pstmt2.executeQuery();
           if(cartrs.next()){
    %>
    <div class="order-details">
      <p><strong>주문번호:</strong> <%= cartrs.getString("orderid") %></p>
      <p><strong>상품 이름:</strong> <%= cartrs.getString("s_name") %></p>
      <p><strong>총 개수:</strong> <%= cartrs.getString("t_quantity") %></p>
      <p><strong>총 금액:</strong> <%= cartrs.getString("t_price") %></p>
      <p><strong>고객 성함:</strong> <%= cartrs.getString("u_name") %></p>
      <p><strong>우편번호 :</strong> <%= cartrs.getString("zipcode") %>
      <p><strong>주소:</strong> <%= cartrs.getString("addr") %></p>
      <p><strong>배송 예정일:</strong> <%= cartrs.getString("s_date") %></p>
    </div>
    <%
          } else {
    %>
      <p>주문정보가 없습니다.</p>
    <%
          }
        }
    		
    		
    	}catch(Exception e) {
          e.printStackTrace();
    %>
      <p>오류가 발생했습니다.</p>
    <%
        } finally {
          if(pstmt1 != null) pstmt1.close();
          if(userrs != null) userrs.close();
          if(pstmt2 != null) pstmt2.close();
          if(cartrs != null) cartrs.close();
        }
      } else {
    %>
      <p>주문번호를 입력해주세요.</p>
    <%
      }
    %>
  </div>
</div>

</body>
</html>
