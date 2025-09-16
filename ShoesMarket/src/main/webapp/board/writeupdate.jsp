<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="model.BoardDTO" %>
<%
  BoardDTO dto = (BoardDTO) request.getAttribute("dto");
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <title>글쓰기</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <meta name="viewport" content="width=device-width, initial-scale=1">
</head>
<%@ include file="/menu.jsp" %>
<body class="container-fluid">

  <div class="card">
    <div class="card-header bg-primary text-white">
      상품 후기 수정
    </div>
    <div class="card-body">
      <form action="BoardUpdateAction.do" method="post">
		<input type="hidden" name="num" value="<%= dto.getNum() %>">
		<input type="hidden" name="id" value="<%= dto.getId() %>">
		<input type="hidden" name="name" value="<%= dto.getName() %>">
		
        <div class="mb-3">
          <label class="form-label">작성자</label>
          <input type="text" class="form-control" value="<%= dto.getName() %>" readonly>
        </div>

        <div class="mb-3">
          <label class="form-label">제목</label>
          <input type="text" class="form-control" name="subject" value="<%= dto.getSubject() %>" required>

        </div>

        <div class="mb-3">
          <label class="form-label">내용</label>
       	  <textarea class="form-control" name="content" rows="8" required><%= dto.getContent() %></textarea>
        </div>

        <button type="submit" class="btn btn-success">수정</button>
        <a href="BoardListAction.do" class="btn btn-secondary">목록</a>
      </form>
    </div>
  </div>
<%@ include file="../footer.jsp" %>
</body>
</html>
