<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>회원가입</title>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="resources/js/register.js"></script>
<script>
function check(){
	var id=$("#id").val();
	if(id==""){
		alert("ID를 입력하세요");
		return;
	}
	$.ajax({
		type:"post",
		async:true,
		url:"idcheck.jsp",
		dataType:"text",
		data:{id:id},
		success:function(data,textStatus){
			var data = data.trim();
			if(data == 'usable'){
				$('#message').text("사용할 수 있는 ID입니다.");
				$('#btn').prop("disabled",true);
			}else{
				$('#message').text("사용할 수 없는 ID입니다.");
				console.log(data);
			}
		},
		error:function(data,textStatus){
			alert("에러가 발생했습니다.");	
		}
	});
	};
</script>
<style>
div.la{margin:20px;}
</style>
</head>
<body>
<%@ include file="menu.jsp" %>
<fmt:setLocale value='<%=request.getParameter("language") %>'/>
<fmt:bundle basename="bundle.message">
<form name="register" action="signupinsert.jsp">
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="id" class="col-form-label">이름</label>
</div>
<div class="col-auto">
  <label for="id" class="visually-hidden"></label>
  <input type="text" class="name" id="name" name="name">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="id" class="col-form-label"><fmt:message key="id"/></label>
</div>
<div class="col-auto">
  <label for="id" class="visually-hidden"></label>
  <input type="text" class="id" id="id" name="id">
</div>
<div class="col-auto">
  <input type="button" class="btn btn-primary mb-3" id="btn" value='<fmt:message key="check"/>' onclick="check()">
    <span id="message"></span>
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="password" class="col-form-label"><fmt:message key="pw"/> </label>
</div>
<div class="col-auto">
  <input type="password" id="pw" name="pw" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="email" class="col-form-label"><fmt:message key="email"/> </label>
</div>
<div class="col-auto">
  <input type="email" id="email" name="email" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="text" class="col-form-label"><fmt:message key="phone"/></label>
</div>
<div class="col-auto">
  <input type="text" id="phone" name="phone" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<div class="row g-3 align-items-center text-center la">
<div class="col-auto">
  <label for="address" class="col-form-label"><fmt:message key="addr"/></label>
</div>
<div class="col-auto">
  <input type="text" id="address" name="address" class="form-control" aria-describedby="passwordHelpInline">
</div>
</div>
<input type="button" value='<fmt:message key="signup"/>'onclick="CheckAddRegister()">
</form>
<%@ include file="footer.jsp" %>

</fmt:bundle>
</body>
</html>