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
			li{
			width:90px;
		}
		li:hover{
			background-color:#5BC0DE;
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
				<legend>新增宠物</legend>
		<form class="form-horizontal" method="post" action="${path }/index/addpet" enctype="multipart/form-data" name="formPw">
			<table>
			
			<tr>
				<td><label class="control-label">宠物名称&nbsp;&nbsp;</label></td>
				<td><input type="text" name="name" class="form-control" placeholder="" style="width:400px" required></td>
				<td></td>
			</tr>
			<tr>
				<td><label class="control-label">年龄&nbsp;&nbsp;</label></td>
				<td><input type="text" name="age" class="form-control" placeholder="" style="width:400px" required></td>
				<td></td>
			</tr>
			<tr>
				<td><label class="control-label">介绍&nbsp;&nbsp;</label></td>
				<td><input type="text" name="introduce" class="form-control" placeholder="" style="width:400px" required></td>
				<td></td>
			</tr>
			<tr>
				<td><label class="control-label">产地&nbsp;&nbsp;</label></td>
				<td><input type="text" name="chandi" class="form-control" placeholder="" style="width:400px" required></td>
				<td></td>
			</tr>
			
			<tr>
				<td><label class="control-label">图片&nbsp;&nbsp;</label></td>
				<td><input type="file" name="file"  class="form-control" style="width:400px"></td>
				<td></td>
			</tr>
			
			
			<tr><td>&nbsp;</td></tr>
			<tr>
					<td><button type="submit" id="login" class="btn btn-primary">新增</button>
	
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
		   
		</script>
	</body>

</html>