<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>회원 정보 수정</title>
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
        <a class="nav-link" style="width:112%;" href="delivery.jsp">상품후기 작성</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" style="width:112%;" href="infohawkin.jsp.jsp">회원 정보</a>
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
    <div class="info-details">
      <form action="editinfo.jsp" method="post">
        <p><strong>비밀번호 변경</strong></p>
        <input type="password" name="oldpw" placeholder="현재 비밀번호"><br><br>
        <input type="password" name="newpw" placeholder="새 비밀번호"><br><br>
        <button type="submit" class="btn btn-primary">비밀번호 변경</button>
      </form>
</div>
</div>
</div>
</body>
</html>