<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="model.BoardDTO" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  BoardDTO dto = (BoardDTO) request.getAttribute("dto");
%>
<%
    String userId = (String) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <title>게시글 상세 보기</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <meta name="viewport" content="width=device-width, initial-scale=1">
</head>
<%@ include file="../menu.jsp" %>
<body class="container-fluid">

  <div class="card">
    <div class="card-header bg-info text-white">
       게시글 상세보기
    </div>
    <div class="card-body">
      <h5 class="card-title">${dto.subject}</h5>
      <p class="text-muted">작성자: ${dto.name} | 작성일: ${dto.regist_day} | 조회수: ${dto.hit}</p>
      <hr>
      <p class="card-text" style="white-space: pre-wrap;">${dto.content}</p>
		<c:if test="${userId == null && userId != dto.id}">	
		<div class="mb-3">
          <label class="form-label">제목</label>
          <input type="text" name="subject" value="${dto.subject}" class="form-control" readonly>
        </div>
        <div class="mb-3">
          <label class="form-label">내용</label>
          <textarea name="content" class="form-control" rows="5" readonly>${dto.content}</textarea>
        </div>
        </c:if>
		<c:if test="${userId != null && (userId == dto.id || userId == 'admin')}">
      <form action="BoardUpdateForm.do" method="post" class="mt-4">
        <input type="hidden" name="num" value="${dto.num}">
        <div class="mb-3">
          <label class="form-label">제목</label>
          <input type="text" name="subject" value="${dto.subject}" class="form-control" readonly>
        </div>
        <div class="mb-3">
          <label class="form-label">내용</label>
          <textarea name="content" class="form-control" rows="5" readonly>${dto.content}</textarea>
        </div>        
        <button type="submit" class="btn btn-warning">수정</button>
      </form>

      <!-- 삭제 버튼 -->
      <form action="BoardDeleteAction.do" method="post" class="mt-3">
        <input type="hidden" name="num" value="${dto.num}">
        <button type="submit" class="btn btn-danger">삭제</button>
      </form>
      </c:if>
  
      <form class="mt-3">
      <a href="BoardListAction.do" class="btn btn-secondary">목록</a>
      </form>
    </div>
  </div>
<%@ include file="../footer.jsp" %>
</body>
</html>
