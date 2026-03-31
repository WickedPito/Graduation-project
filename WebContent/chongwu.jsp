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
		position:absolute;
		top:500px;
		left:300px;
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
<div class="row" style="margin-left:30px;margin-right:30px;margin-top:50px;">
    <c:forEach items="${ list}" var="pet">
    <div class="col-sm-6 col-md-3">
        <a href="#" class="thumbnail">
            <img src="${path }/images/${pet.img}"
                 alt="通用的占位符缩略图" style="width:250px;height:200px">
        </a>
        <div class="caption" style="text-align:center;">
                <h3>${pet.name }</h3>
                <p>年龄:${pet.age }岁 ${pet.chandi } 发布者:${pet.username }</p>
                <p style="height:100px">${pet.introduce }</p>               
                <p>                    
                    <button class="btn btn-info btn-sm" onclick="book(${pet.id})">
                                                                         现在领养
                    </button>
                    <a class="btn btn-success btn-sm" href="${path }/pay.jsp">
                                                                         认养
                    </a>
                </p>
        </div>
       
    </div>
    </c:forEach>
</div>

 
</div>


</body>
<script>
function book(id){
	//if(id<5) return;
	if(confirm("确定现在领养吗？")){
		window.location.href="${path }/index/tobook?id="+id;
	}
}
  
</script>
</html>