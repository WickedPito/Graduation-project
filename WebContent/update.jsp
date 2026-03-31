<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel="stylesheet" type="text/css" href="${path}/dist/css/bootstrap.min.css">
<title></title>
    <script src="${pageContext.request.contextPath}/dist/js/jquery.min.js"></script>
    <script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
<style>
			table{
				width:50%;
				margin:auto;
				margin-top: 50px;
				border: 0px solid #999;
				border-collapse: collapse;
			}
			table td{
				border: 0px solid #999;
				height: 30px;
			}
			h3{
				color: white;
				text-shadow: 2px 2px 4px #000000;
				font-size: 32px;
			}
			input{
				width:95%;
				height:100%;
			}
			span{
				color: #ccc;
				padding-left: 10px;
			}
			/* div{
				width: 300px;
				margin: auto;
				
			} */
			button{
				width: 80px;
				text-align: center;
				margin-left:400px;
			}
			body{
			    background-color:#EEEEEE;
			}
		</style>
</head>
<body>
    <%@ include file="../nav.jsp" %>

    <div style="background-color:#EEEEEE;height:1000px;margin-top:-20px">
    <br><br>
<form action="${pageContext.request.contextPath}/user/update" class="form-horizontal" role="form"  id="form1">
		<table>
			<caption><h3></h3></caption>
			<tr>
				<td>用户名</td>
				<td><input type="text" name="username" value="${user.username}" readonly class="form-control" id="a1"></td>
				<td><span>请输入用户名,不能重复></td>
			</tr>
			<tr>
				<td>密码</td>
				<td><input type="text" name="password" value="${user.password}" class="form-control" id="a2"></td>
				<td><span>请输入用户密码</span></td>
			</tr>
			<tr>
				<td>手机号</td>
				<td><input type="text" name="phone" value="${user.phone}" class="form-control" required></td>
				<td><span>请输入名称</span></td>
				<input type="hidden" name="id" value="${user.id}" />
			</tr>
			
		</table>
		<br><br>
		<div>
			<button type="button" class="btn btn-primary" id="reg">修改</button>
		</div>
		</form>
		</div>
</body>
<script>
$("#reg").click(function(){ 
	if($("#a1").val().length!=0&&$("#a2").val().length!=0){
		/* $.ajax({url:"${path}/index/check",
	       	data: {name:$("#a1").val()},
	       	success:function(data){
	           if(data=="false"){
	           	  alert("用户名重复");
	           	}else{
	           		$("#form1").submit();
	           	}
	       }}); */
		$("#form1").submit();  
	}
});
</script>
</html>