<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="path" value="${pageContext.request.contextPath}" scope="application"></c:set>

<div style="background-color:#2189FF">
<div class="container" style="text-align:center">
	<img src="${path }/images/aa.jpg" alt="First slide" style="height:250px;width:400px">
	<%-- <img src="${path }/images/bb.jpg" alt="First slide" style="height:250px;width:400px"> --%>
</div>
<!-- 轮播end -->
<nav class="navbar navbar-default" role="navigation">
	<div class="container-fluid" style="padding-right:0px">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#example-navbar-collapse">
				<span class="sr-only">切换导航</span> <span class="icon-bar"></span> <span
					class="icon-bar"></span> <span class="icon-bar"></span>
			</button>

		</div>
		<div class="collapse navbar-collapse" id="example-navbar-collapse" style="padding-right:0px">
			<ul class="nav navbar-nav" style="width:100%">
				<li><a href="${path }/index/chongwu"><b>宠物列表</b></a></li>
				<li><a href="${path }/index/myorderf"><b>我的发布</b></a></li>
				<li><a href="${path }/index/myorder"><b>我的领养</b></a></li>
				<c:if test="${role=='' }">
								
				</c:if>	
	            <c:if test="${null==user }">
				<li><a href="${path }/login.jsp"><b>登录</b></a></li>
				</c:if>
				
				<c:if test="${null!=user }">
				<li><a href="${path }/addpet.jsp"><b>发布宠物</b></a></li>
				<li><a href="${path }/index/mypet"><b>宠物下架</b></a></li>				
				<li><a href="${path }/update.jsp"><b>修改资料</b></a></li>
				<li style="width:100px"><a href="${path }/index/rescue"><b>同城救助站</b></a></li>
				</c:if>
				<li><a href="${path }/index/info"><b>宠物动态</b></a></li>
				<li><a href="${path }/index/hospital"><b>宠物医院</b></a></li>
				<%-- <li><a href="${path }/register.jsp"><b>注册</b></a></li> --%>
				
				
				<li><a href="${path }/admin/login.jsp"><b>后台管理</b></a></li>
				 <li class="dropdown pull-right">
                
                <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                    <span class="glyphicon glyphicon-user"></span> <c:if test="${null!=user }">${user.username }</c:if> <b class="caret"></b>
                </a>
                <ul class="dropdown-menu">
                
                    <li><a href="${path }/user/logout">退出</a></li>
                   
                </ul>
                </li>
			</ul>
			</div>
		</div>
</nav>
</div>
<script>
</script>




