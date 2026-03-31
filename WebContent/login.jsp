<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>

	<head>
		<meta charset="UTF-8">
		<title></title>
		<link rel="stylesheet" type="text/css" href="${path}/dist/css/bootstrap.min.css">
		<style type="text/css">
			#lay_outer {
				border: 1px solid #ccc;
				border-radius: 6px 6px 0 0;
				padding: 20px 30px;
				margin-top: 100px;
				margin:0 auto;
				width:700px;
			}
			body{
			    background-color:#EEEEEE;
			}
		</style>		
		<script src="${pageContext.request.contextPath}/dist/js/jquery.min.js"></script>
		<script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
	</head>

	<body>
      <%@ include file="../nav.jsp" %>

      <div style="background-color:#EEEEEE;height:1000px;margin-top:-20px">
      <br><br>
			<div id="lay_outer">
			<fieldset>
				<legend>用户登录入口</legend>
		<form class="form-horizontal" role="form" action="" id="form1">
			<table>
			<tr>
				<td><label class="control-label">用户名&nbsp;&nbsp;</label></td>
				<td><input type="text" id="id" class="form-control" placeholder="请输入名字" style="width:400px"></td>
				<td></td>
			</tr>
			<tr>
				<td><label class="control-label">密码&nbsp;&nbsp;</label></td>
				<td><input type="password" id="password" class="form-control" placeholder="请输入密码" style="width:400px"></td>
				<td><span id="validate" style="display:none">请全部正确填写！</span></td>
			
			</tr>
			<tr>
				<td><label class="control-label">角色&nbsp;&nbsp;</label></td>
				<td><select class="form-control" style="width:400px" id="role">
				<option value="user">普通用户</option>
				<option value="rescue">救助站</option>
				<option value="hospital">宠物医院</option>
				</select></td>
				<td></td>
			</tr>
			<tr><td>&nbsp;</td></tr>
			<tr>
					<td><button type="button" id="login" class="btn btn-primary">登录</button>
					<a class="btn btn-info" href="${path }/register.jsp"><b>注册</b></a>
					</td>
					<td></td>
					<td></td>
			</tr>
			</table>
		</form>
		</fieldset>
		</div>
		</div>
		<script>
		    
		    $("#login").click(function(){
		        $.ajax({url:"${pageContext.request.contextPath}/user/login",
		        	data: {id:$("#id").val(), password:$("#password").val(), role:$("#role").val()},
		        	success:function(data){
		            if(data=="right"){
		            	window.location.href="${pageContext.request.contextPath}/index.jsp";
		            	}else{
		            		$('#validate').css('display','block');
		            	}
		        }});
		    });
		   
		</script>
	</body>

</html>