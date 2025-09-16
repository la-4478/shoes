<%@ page language="java" contentType="text/html; charset=utf-8" %>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
   <% String userId1 = (String) session.getAttribute("userId"); %>
<!DOCTYPE html>
<html>
<head>
<title>상품 후기 게시판</title>
  <script>
    function checkForm(){
      var id = '<%= session.getAttribute("userId") != null ? session.getAttribute("userId") : "" %>';
      if(!id){
        alert("로그인이 필요합니다.");
        location.href="login.jsp";
        return false;
      }
      location.href = "./BoardWriterForm.do?id=" + id;
    }
  </script>
<style>
*{color:black;}
</style>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
</head>

<jsp:include page="/menu.jsp"/>
<body class="container-fluid">

<!-- 상단 제목 및 검색 버튼 -->
<div class="d-flex justify-content-between align-items-center mb-3">
<h2> 상품 후기 목록</h2>
<div align="left">				
  <form method="post" action="BoardListAction.do" class="d-flex">
    <select name="item" class="form-select me-2" style="width:auto;">
      <option value="subject" ${param.item == 'subject' ? 'selected' : ''}>제목</option>
      <option value="name" ${param.item == 'name' ? 'selected' : ''}>글쓴이</option>
    </select>
    <input name="text" type="text" class="form-control me-2" value="${param.text != null ? param.text : ''}" style="width:200px;" />
    <input type="submit" class="btn btn-primary" value="검색" />
  </form>	
  	<% if("admin".equals(userId1)){ %>
  	<div class="py-3" align="right">							
	<a href="#" onclick="checkForm(); return false;" class="btn btn-primary">&laquo;글쓰기</a>				
	</div>
	<%}%>
</div>
</div>
  <!-- 게시판 테이블 -->
  <table class="table table-hover table-bordered text-center align-middle">
    <thead class="table-light">
      <tr>
        <th>번호</th>
        <th>제목</th>
        <th>작성자</th>
        <th>작성일</th>
        <th>조회수</th>
      </tr>
    </thead>
    <tbody>
  <c:forEach var="item" items="${list}">
    <tr>
      <td>${item.num}</td>
      <td class="text-start">
        <a href="BoardViewAction.do?num=${item.num}" class="text-decoration-none">${item.subject}</a>
      </td>
      <td>${item.name}</td>
      <td>${item.regist_day}</td>
      <td>${item.hit}</td>
    </tr>
  </c:forEach>
</tbody>
  </table>

  <!-- 페이지네이션 -->
  <nav class="mt-4">
    <ul class="pagination justify-content-center">
     <c:if test="${page > 1}">
     	<li class="page-item">
     	<a class="page-link" href="BoardListAction.do?page=${page-1}">이전</a>
     </c:if>
    
      <c:forEach begin="1" end="${maxPage}" var="i">
        <li class="page-item">
        <a class="page-link" href="BoardListAction.do?page=${i}&item=${param.item}&text=${param.text}">${i}</a>
        </li>
      </c:forEach>
      
     	<c:if test="${page < maxPage}">
     	<li class="page-item">
     	<a class="page-link" href="BoardListAction.do?page=${page+1}">다음</a>
     	</c:if>
    </ul>
  </nav>

</body>
<%@ include file="/footer.jsp" %>
</html>