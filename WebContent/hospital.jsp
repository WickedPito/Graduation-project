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
#lay_outer {
		border: 1px solid #ccc;
		border-radius: 6px 6px 0 0;
		padding: 20px 30px;
		margin:0 auto;
		margin-top:50px;
		width: 700px;
	}
	
	table{
		width: 100%;
	}
	
	a {
		cursor: pointer;
	}
</style>
<script type="text/javascript" src="${path}/dist/js/jquery.min.js"></script>
<script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
</head>
<body>
<%@ include file="../nav.jsp" %>

<div style="background-color:#EEEEEE;height:1000px;margin-top:-20px">
<br><br>
<div style="text-align:center"></div>
 <div id="lay_outer">
			<fieldset>
				<legend>宠物医院</legend>
		
			<table>
			<tr>
				<td><b>联系电话</b></td>				
				<td><b>医院名称</b></td>
				<td><b>医院介绍</b></td>
				<td><b>所在城市</b></td>
				<td><b>操作</b></td>
			</tr>
			<tr><td>&nbsp;</td></tr>
			<c:forEach items="${ list}" var="res">
			<tr>
				<td>${res.phone}</td>
				<td>${res.name}</td>
				<td>${res.introduce}</td>
				<td>${res.city}</td>
				<td><button class="btn btn-danger btn-sm" onclick="yy()">预约</button></td>
			</tr>
			</c:forEach>
			<tr><td>&nbsp;</td></tr>
			<tr><td><a href="${path }/addtiyan.jsp" class="btn btn-primary btn-sm">发布体验</a></td></tr>
			</table>
		</fieldset>
		</div>
</div>


</body>
<script>
function yy(){
	alert("预约成功");
}
  
</script>
</html>