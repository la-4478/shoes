<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>신발몰 로그인</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="resources/js/login.js"></script>
<style>
html, body {
  height: 100%;
}

.form-signin {
  max-width: 400px;
  padding: 2rem;
  margin: auto;
}

.form-signin .form-floating:focus-within {
  z-index: 2;
}

.hidden {
  display: none;
}
</style>
<script>
function toggleLoginForm() {
  var type = document.querySelector('input[name="loginType"]:checked').value;
  if (type === "user") {
    document.getElementById("userLogin").classList.remove("hidden");
    document.getElementById("adminLogin").classList.add("hidden");
  }
  window.onload = toggleLoginForm;
</script>
</head>
<body>
<%@ include file="menu.jsp" %>

<div class="container mt-5">
  <main class="form-signin">
    <div id="userLogin">
      <form name="userLoginForm" action="loginpro.jsp" method="post" onsubmit="return Checklogin();">
        <h1 class="h3 mb-3 fw-normal text-center">로그인</h1>
        <div class="form-floating mb-3">
          <input type="text" class="form-control" name="userId" id="userIdInput" placeholder="아이디" required>
          <label for="userIdInput">아이디</label>
        </div>
        <div class="form-floating mb-3">
          <input type="password" class="form-control" name="password" id="userPasswordInput" placeholder="비밀번호" required>
          <label for="userPasswordInput">비밀번호</label>
        </div>
        <button class="btn btn-primary w-100 py-2" type="submit">로그인</button>
      </form>
    </div>
  </main>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>