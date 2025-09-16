<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=utf-8" %>
<%@ include file="dbconn.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <title>상품 후기 작성</title>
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
      padding: 30px;
    }
    form {
      background: white;
      padding: 30px 40px;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      text-align: center;
      width: 400px;
    }
    input#orderid {
      width: 100%;
      padding: 10px;
      font-size: 1rem;
      border: 1px solid #ced4da;
      border-radius: 4px;
    }
    button {
      margin-left: 10px;
    }
  </style>
  <script>
    function loginCheck(){
      var id = '<%= session.getAttribute("userId") != null ? session.getAttribute("userId") : "" %>';
      if(!id){
        alert("로그인이 필요합니다.");
        location.href="login.jsp";
        return false;
      }
      location.href = "./BoardWriterForm.do?id=" + id;
    }
  </script>
</head>
<body>

<%@ include file="menu.jsp" %>

<div class="container-flex">
  <div class="sidebar">
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link" style="width:150%;" href="orderhawkin.jsp">주문 내역</a>
      </li>
      <li class="nav-item">
        <a class="nav-link active" style="width:112%;" href="delivery.jsp">상품후기 작성</a>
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
      String userId = (String) session.getAttribute("userId");
      if(userId == null || userId.trim().equals("")) {
    %>
      <div class="alert alert-warning" role="alert">
        로그인이 필요합니다. <a href="login.jsp" class="alert-link">로그인 페이지로 이동</a>
      </div>
    <%
        return;
      }

      String orderid = request.getParameter("orderid");
      if(orderid == null || orderid.trim().equals("")) {
    %>
      <form method="get" action="delivery.jsp">
        <div class="mb-3">
          <label for="orderid" class="form-label">주문번호를 입력하세요</label>
          <input type="text" id="orderid" name="orderid" class="form-control" placeholder="주문번호 입력">
        </div>
        <button type="submit" class="btn btn-primary">조회</button>
      </form>
    <%
        return;
      }

      PreparedStatement pstmt = null;
      ResultSet rs = null;
      String user_name = null;

      try {
		String sql3 = "SELECT * FROM usersign WHERE id = ? ";
		pstmt = conn.prepareStatement(sql3);
		pstmt.setString(1, userId);
		rs = pstmt.executeQuery();
		
        if(rs.next()) {
            user_name = rs.getString("name_id");
          } else {
      %>
        <div class="alert alert-danger" role="alert">
          회원 정보가 없습니다.
        </div>
   	 <%
          return;
        }
        rs.close();
        pstmt.close();  
    	  
    	
        // 1. 주문번호 + 로그인 아이디 일치 여부 확인
        String sql = "SELECT * FROM cart WHERE orderid = ? AND u_name = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, orderid);
        pstmt.setString(2, userId);
        rs = pstmt.executeQuery();

        if(!rs.next()) {
    %>
      <div class="alert alert-danger" role="alert">
        주문번호가 올바르지 않거나 해당 주문 내역이 없습니다.
      </div>
    <%
          return;
        }
        rs.close();
        pstmt.close();

        // 2. 배송정보 조회 (user_name 기준)
        String sql2 = "SELECT s_name, name_id, s_info FROM delivery WHERE name_id = ?";
        pstmt = conn.prepareStatement(sql2);
        pstmt.setString(1, user_name);
        rs = pstmt.executeQuery();

        if(!rs.next()) {
    %>
      <div class="alert alert-warning" role="alert">
        배송 정보가 없습니다.
      </div>
    <%
          return;
        }

        String shoes_name = rs.getString("s_name");
        String order_name = rs.getString("name_id");
        String d_info = rs.getString("s_info");

        // 배송 상태 출력 및 후기 작성 버튼 처리
        if("배송완료".equals(d_info)) {
    %>
      <div class="card text-center" style="width: 100%;">
        <div class="card-body">
          <h5 class="card-title">배송 정보</h5>
          <p class="card-text"><strong>배송 상품:</strong> <%= shoes_name %></p>
          <p class="card-text"><strong>주문자 성명:</strong> <%= order_name %></p>
          <p class="card-text"><strong>배송 상태:</strong> <%= d_info %></p>
          <h5 class="text-success">배송이 완료되었습니다.</h5>
          <button class="btn btn-primary mt-3" onclick="loginCheck()">상품 후기 작성</button>
        </div>
      </div>
    <%
        } else {
    %>
      <div class="alert alert-danger" role="alert">
        배송이 완료되어야 후기를 작성할 수 있습니다.
      </div>
    <%
        }
      } catch(Exception e) {
        e.printStackTrace();
    %>
      <div class="alert alert-danger" role="alert">
        오류가 발생했습니다. 관리자에게 문의하세요.
      </div>
    <%
      } finally {
        if(rs != null) try { rs.close(); } catch(Exception e) {}
        if(pstmt != null) try { pstmt.close(); } catch(Exception e) {}
      }
    %>
  </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
