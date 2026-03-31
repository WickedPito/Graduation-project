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

    <form method="post" action="${path }/user/aupdates" name="formPw">
			<table width="70%" align="center" border="0" cellpadding="4" cellspacing="1" bgcolor="#CBD8AC" style="margin-top:38px;margin-left:10px">
				
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				    名称：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" readonly  value="${admin.username}" name="username" size="20" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       密码：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" value="${admin.password }" name="password"  size="22" required/>
				    </td>
				</tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				       手机号：
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				        <input class="form-control" type="text" value="${admin.phone }" name="phone"  size="22" required/>
				        <input type="hidden" name="id" value="${admin.id}"/>
				    </td>
				</tr>
				
				<tr><td>&nbsp;</td></tr>
				<tr bgcolor="#FFFFFF">
				    <td width="25%" bgcolor="#FFFFFF" align="right">
				   
				    </td>
				    <td width="75%" bgcolor="#FFFFFF">
				     <button type="submit" class="btn btn-primary">修改</button>
				    </td>
				</tr>
			</table>
			</form>
</div>
</body>
</html>