<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ include file="dbconn.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>회원 정보 확인</title>
</head>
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
  .info-details {
    background: white;
    padding: 30px 40px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    width: 500px;
    text-align: center;
  }
  .info-details p {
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
        <a class="nav-link" style="width:112%;"  href="delivery.jsp">상품후기 작성</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="infohawkin.jsp.">회원 정보</a>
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
      PreparedStatement pstmt = null;
      ResultSet rs = null;

      if(password != null && !password.trim().equals("")){
        try {
          String sql = "select * from usersign where pw=?";
          pstmt = conn.prepareStatement(sql);
          pstmt.setString(1, password);
          rs = pstmt.executeQuery();

          if(rs.next()) {
    %>
    <div class="info-details">
      <p><strong>이름:</strong> <%= rs.getString("name_id") %></p>
      <p><strong>아이디:</strong> <%= rs.getString("id") %></p>
      <p><strong>비밀번호:</strong> <%= rs.getString("pw") %></p>
      <p><strong>이메일:</strong> <%= rs.getString("email") %></p>
      <p><strong>전화번호:</strong> <%= rs.getString("phone") %></p>
      <p><strong>주소 :</strong> <%= rs.getString("address") %>
    </div>
    <%
          } else {
    %>
      <p>고객정보가 없습니다.</p>
    <%
          }
        } catch(Exception e) {
          e.printStackTrace();
    %>
      <p>오류가 발생했습니다.</p>
    <%
        } finally {
          if(pstmt != null) pstmt.close();
          if(rs != null) rs.close();
        }
      } else {
    %>
      <p>비밀번호를 입력해주세요.</p>
    <%
      }
    %>
  </div>
</div>
<%@ include file="footer.jsp" %>
</body>
</html>