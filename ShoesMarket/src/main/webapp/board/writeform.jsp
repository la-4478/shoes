<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="/dbconn.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<%
String userId2 = (String) session.getAttribute("userId");
String orderid = (String) session.getAttribute("orderId");
PreparedStatement pstmt = null;
ResultSet rs = null;
String shoename = null;

try{
	String sql = "select * from cart where orderid=?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, orderid);
	rs = pstmt.executeQuery();
	if(rs.next()){ 
	shoename = rs.getString("s_name");
	}
}catch(Exception e){
e.printStackTrace();
}
%>
<html lang="ko">
<head>
  <title>글쓰기</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <meta name="viewport" content="width=device-width, initial-scale=1">
</head>
<%@ include file="../menu.jsp" %>
<body class="container-fluid">
<% if("admin".equals(userId2)){%>
 <div class="card">
    <div class="card-header bg-primary text-white">
      상품 후기 작성
    </div>
    <div class="card-body">
      <form action="BoardWriterAction.do" method="post">
        <input type="hidden" name="id" value="${id}">
        <input type="hidden" name="name" value="${name}">

        <div class="mb-3">
          <label class="form-label">작성자</label>
          <input type="text" class="form-control" value="${name}" readonly>
        </div>

        <div class="mb-3">
          <label class="form-label">제목</label>
          <input type="text" class="form-control" name="subject" value="" required>
        </div>

        <div class="mb-3">
          <label class="form-label">내용</label>
          <textarea class="form-control" name="content" rows="8" required></textarea> 
        </div>
        <button type="submit" class="btn btn-success">등록</button>
        <a href="BoardListAction.do" class="btn btn-secondary">목록</a>
      </form>
    </div>
  </div>
  <%}else {%>
  <div class="card">
    <div class="card-header bg-primary text-white">
      상품 후기 작성
    </div>
    <div class="card-body">
      <form action="BoardWriterAction.do" method="post">
        <input type="hidden" name="id" value="${id}">
        <input type="hidden" name="name" value="${name}">

        <div class="mb-3">
          <label class="form-label">작성자</label>
          <input type="text" class="form-control" value="${name}" readonly>
        </div>

        <div class="mb-3">
          <label class="form-label">제목</label>
          <input type="text" class="form-control" name="subject" value="<%=shoename %> 리뷰" required>
        </div>

        <div class="mb-3">
          <label class="form-label">내용</label>
          <textarea class="form-control" name="content" rows="8" required>주문한 신발 : <%= shoename %> </textarea> 
        </div>
        <button type="submit" class="btn btn-success">등록</button>
        <a href="BoardListAction.do" class="btn btn-secondary">목록</a>
      </form>
    </div>
  </div>
  <%} %>
<%@ include file="../footer.jsp" %>
</body>
</html>
