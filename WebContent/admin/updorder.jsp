<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>    
<c:set var="path" value="${pageContext.request.contextPath}" scope="application"></c:set>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title></title>
    <link rel="stylesheet" type="text/css" href="${path }/dist/css/bootstrap.min.css" />
    <script type="text/javascript" src="${path}/dist/js/jquery.min.js"></script>
    <script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
</head>
<body style="background-color:#2a8dc8">

<%@ include file="../admin/top.jsp" %>
 
 <%@ include file="../admin/menu.jsp" %>

 <%@ include file="../admin/right.jsp" %>
 <div style="height:535px;background-color:#ffffff;margin-left:-20px;" class="col-md-10 col-sm-10">

    <form method="post" action="${path }/index/updorder" name="formPw">
			<table width="70%" align="" border="0" cellpadding="4" cellspacing="1" bgcolor="#CBD8AC" style="margin-top:38px;margin-left:10px">
				
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				    用户名：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="username" value="${order.username }" size="20" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       宠物名称：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="petname" value="${order.petname }"  size="22" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       年龄：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="age" value="${order.age }" size="22" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       发布人：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="publisher" value="${order.publisher }" size="22" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       电话：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="phone" value="${order.phone }" size="22" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       城市：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" name="city" value="${order.city }" size="22" required/>
				    </td>
				</tr>
				<input type="hidden" name="id" value="${order.id }">
				<tr><td>&nbsp;</td></tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				   
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				     <button type="submit" class="btn btn-primary">提交</button>
				    </td>
				</tr>
			</table>
			</form>
</div>
</body>
</html>