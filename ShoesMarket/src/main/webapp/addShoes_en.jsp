<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    <%@ page contentType="text/html; charset=utf-8" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>신발 신규 등록</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="resources/js/insert_en.js"></script>
</head>
<style>
*{border:0; padding:0;}
form{width :30%;}
form label{width:50%!important}
</style>
</head>
<body>
<%@ include file="ad_out_menu_en.jsp" %>

<fmt:setLocale value='<%=request.getParameter("language") %>'/>
<fmt:bundle basename="bundle.message_en">
<form name="addShoes" action="shoesInsert.jsp" method="post" enctype="multipart/form-data" style="width:40%;">
<div class="row mb-3">
  <label for="text" class="col-sm-2 col-form-label"><fmt:message key="name"/></label>
  <div class="col-sm-10">
    <input type="text" class="form-control" id="s_name" name="s_name">
  </div>
</div>
<div class="row mb-3">
  <label for="text" class="col-sm-2 col-form-label"><fmt:message key="maker"/></label>
  <div class="col-sm-10">
    <input type="text" class="form-control" id="s_maker" name="s_maker">
  </div>
</div>
<div class="row mb-3">
  <label for="text" class="col-sm-2 col-form-label"><fmt:message key="price"/></label>
  <div class="col-sm-10">
    <input type="text" class="form-control" id="s_price" name="s_price">
  </div>
</div>
<div class="row mb-3">
  <label for="text" class="col-sm-2 col-form-label"><fmt:message key="description"/></label>
  <div class="col-sm-10">
    <input type="text" class="form-control" id="s_description" name="s_description">
  </div>
  </div>
  <div class="row mb-3">
  <label for="file" class="col-sm-2 col-form-label"><fmt:message key="filename"/></label>
  <div class="col-sm-10">
    <input type="file" class="form-control" id="s_filename" name="s_filename" value="aaa">
  </div>
<div class="col-auto">
  <input type="button" class="btn btn-primary mb-3" value='<fmt:message key="button" />' onclick="CheckAddShoes()">

</div>
</div>
</form>
<%@ include file="footer_en.jsp" %>
</fmt:bundle>
</body>
</html>