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
				<legend>认养支付</legend>
		<form class="form-horizontal" role="form" action="${path }/index/" id="form1">
			<table>
			<tr>
				<td><label class="control-label">&nbsp;&nbsp;</label></td>
				<td><img alt="" src="${path }/images/zhifubao.jpg" width=100px></td>
				<td></td>
			</tr>
			<tr><td>&nbsp;</td></tr>
			<tr>
				<td><label class="control-label">支付金额&nbsp;&nbsp;</label></td>
				<td><input type="text" name="" value="" class="form-control" placeholder="请输入" style="width:400px"></td>
				<td></td>
			</tr>
			<tr><td>&nbsp;</td></tr>
			<tr>
					<td><button type="button" onclick="pay()" class="btn btn-primary btn-sm">确认支付</button>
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
		    function pay(){
		    	alert("谢谢,支付成功");
		    	window.location.href="${path}/index/chongwu";
		    }
		</script>
	</body>

</html>