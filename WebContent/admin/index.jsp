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
 <div style="height:535px;background-color:#ffffff;padding-left:0px" class="col-md-10 col-sm-10">
      
      
     
      
 </div>
 </body>
 <script>
 function deletepl(id){
	 if(confirm("确定解约吗？")){
		 window.location.href="${path}/admin/delete?id="+id;
	 }
 }
 function add(){
	 window.location.href="${path}/admin/addplayer.jsp";
 }
 function update(id){
	 
	 window.location.href="${path}/admin/updateplayer.jsp?id="+id;
 }
 </script>
</html>
