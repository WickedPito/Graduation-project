<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="path" value="${pageContext.request.contextPath}" scope="application"></c:set>

<c:if test="${admin==null }">
 <c:redirect url="../admin/login.jsp"></c:redirect>
 </c:if>
    
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
   <title>
   </title>
    <link rel="stylesheet" type="text/css" href="${path }/dist/css/bootstrap.min.css" />
    <script type="text/javascript" src="${path}/dist/js/jquery.min.js"></script>
    <script type="text/javascript" src="${path}/dist/js/bootstrap.min.js"></script>
   
  </head>
  

 <body style="background-color:#2a8dc8">
 
 <%@ include file="../admin/top.jsp" %>
 
 <%@ include file="../admin/menu.jsp" %>

 <%@ include file="../admin/right.jsp" %>
 <div style="height:535px;background-color:#ffffff;margin-left:-20px;" class="col-md-10 col-sm-10">
      
  <table class="table" style="width:98%;margin: 10px auto">
  <thead>
    <tr>
      
      <th>用户名</th>
      <th>密码</th>
      <th>手机号</th>
      <th>操作</th>
      <th>操作</th>
      </tr>
  </thead>
  <tbody>
  <c:forEach items="${list }" var="user">
    <tr class="danger">
     
      <td>${user.username }</td>
      <td>${user.password }</td>
      <td>${user.phone }</td>
      <td><a class="btn btn-danger" href="${path}/user/preupdate?username=${user.username}
      &password=${user.password}&phone=${user.phone}&id=${user.id}">修改</a></td>
      <td><a class="btn btn-danger" href="#" onclick="deletes(${user.id})">删除</a></td>
     </tr>
     
   </c:forEach>
  </tbody>
</table>     
	  
 </div>
 </body>
 <script>
 	function deletes(uid){
 		
 		window.location.href="${path}/index/deleteuser?id="+uid;
 	}
 </script>
</html>
