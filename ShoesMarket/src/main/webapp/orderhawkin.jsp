<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<title>마이페이지</title>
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
    justify-content: center; /* 가로 중앙 */
    align-items: center;     /* 세로 중앙 */
    background-color: #f8f9fa;
  }
  form {
    background: white;
    padding: 30px 40px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    text-align: center;
  }
  input#orderid {
    width: 300px;
    padding: 10px;
    font-size: 1rem;
    border: 1px solid #ced4da;
    border-radius: 4px;
  }
  button {
    margin-left: 10px;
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
    <form action="orderhistory.jsp" method="post">
    <input type="hidden" id="orderid" name="orderid">
      <label for="orderid" style="font-weight:bold; font-size:1.2rem;">비밀번호 입력</label><br><br>
      <input type="password" id="password" name="password" placeholder="비밀번호를 입력하세요">
      <button type="submit" class="btn btn-primary">검색</button>
    </form>
  </div>
</div>


<%@ include file="footer.jsp" %>
</body>
</html>