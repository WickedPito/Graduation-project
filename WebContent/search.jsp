<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="path" value="${pageContext.request.contextPath}" scope="application"></c:set>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>主页</title>
<link rel="stylesheet" type="text/css" href="${path}/dist/css/bootstrap.min.css">

<style>
li{
	width:90px;
}
li:hover{
	background-color:#5BC0DE;
}
</style>
<script type="text/javascript" src="${path}/dist/js/jquery.min.js"></script>
<script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
</head>
<body>
<%@ include file="../nav.jsp" %>

<div style="background-color:#EEEEEE;height:1000px;margin-top:-20px">
<br>

 <div class="row" style="margin-left:30px;margin-right:30px;margin-top:50px;">
    <div class="col-sm-6 col-md-3">
        <a href="#" class="thumbnail">
            <img src="${path }/images/${img}"
                 alt="通用的占位符缩略图">
        </a>
        <br>
        <h3 style="margin-left:60px;margin-top:-20px">${name }</h3>
        <a class="btn btn-info" style="margin-left:100px" href="${path }/index/comment?name=${name }&price=${price}">立即投保</a>
    </div>
 
</div>
</div>


</body>
</html>