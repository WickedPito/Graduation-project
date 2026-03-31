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
			/* span{
				color: #ccc;
				padding-left: 10px;
			} */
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
			li{
	          width:90px;
            }
           li:hover{
	         background-color:#5BC0DE;
           }
		</style>
</head>
<body>
    <%@ include file="../nav.jsp" %>

    <div style="background-color:#EEEEEE;height:1000px;margin-top:-20px">
    <br><br>
<form action="${pageContext.request.contextPath}/user/register" class="form-horizontal" role="form"  id="form1">
		<table>
			<caption><h3>用户注册入口</h3></caption>
			<tr>
				<td>用户名</td>
				<td style="width:300px"><input type="text" name="username" class="form-control" id="a1"></td>
				<td><span>请输入用户名,不能重复</td>
			</tr>
			<tr>
				<td>密码</td>
				<td style="width:300px"><input type="password" name="password" class="form-control" id="a2" ></td>
				<td><span>请输入用户密码</span></td>
			</tr>
			<tr>
				<td>手机号</td>
				<td style="width:300px"><input type="text" name="phone" class="form-control" required></td>
				<td><span>请输入</span></td>
			</tr>
			<tr>
				<td>机构名称</td>
				<td style="width:300px"><input type="text" name="name" class="form-control"></td>
				<td><span>普通用户可不填写</span></td>
			</tr>
			<tr>
				<td>机构介绍</td>
				<td style="width:300px"><input type="text" name="introduce" class="form-control"></td>
				<td><span>普通用户可不填写</span></td>
			</tr>
			<tr>
				<td>所在城市</td>
				<td style="width:300px"><input type="text" name="city" class="form-control" required></td>
				<td><span></span></td>
			</tr>
			<tr>
				<td>注册角色</td>
				<td style="width:300px">
				<select class="form-control" name="role">
				<option value="user">普通用户</option>
				<option value="rescue">救助站</option>
				<option value="hospital">宠物医院</option>
				</select>
					</td>
				<td><span></span></td>
			</tr>
			
		</table>
		<br><br>
		<div>
			<button type="button" class="btn btn-primary" id="reg">注册</button>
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