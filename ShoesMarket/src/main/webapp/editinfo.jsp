<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ include file="dbconn.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>비밀번호 변경 결과</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="text-center" style="padding-top: 100px;">
<%
  String oldpw = request.getParameter("oldpw");
  String newpw = request.getParameter("newpw");
  String userId = (String) session.getAttribute("userId");

  boolean success = false;
  String errorMessage = "";

  if (userId == null) {
    errorMessage = "로그인이 필요합니다.";
  } else if (oldpw != null && newpw != null && !oldpw.trim().isEmpty() && !newpw.trim().isEmpty()) {
    PreparedStatement pstmt = null;
    try {
      String sql = "UPDATE usersign SET pw = ? WHERE id = ? AND pw = ?";
      pstmt = conn.prepareStatement(sql);
      pstmt.setString(1, newpw);
      pstmt.setString(2, userId);
      pstmt.setString(3, oldpw);
      int result = pstmt.executeUpdate();

      if (result > 0) {
        success = true;
      } else {
        errorMessage = "기존 비밀번호가 일치하지 않거나 사용자 정보가 잘못되었습니다.";
      }
    } catch(Exception e) {
      e.printStackTrace();
      errorMessage = " 오류가 발생했습니다. 다시 시도해주세요.";
    } finally {
      if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
    }
  } else {
    errorMessage = " 모든 항목을 입력해 주세요.";
  }
%>

<%
  if (success) {
%>
    <h3 style="color: green;"> 비밀번호가 성공적으로 변경되었습니다.</h3>
    <a href="shoesmarket.jsp" class="btn btn-success mt-4">메인 홈페이지로 가기</a>
<%
  } else {
%>
    <h3 style="color: red;"><%= errorMessage %></h3>
    <a href="editinformation.jsp" class="btn btn-danger mt-4">다시 시도하기</a>
<%
  }
%>

</body>
</html>