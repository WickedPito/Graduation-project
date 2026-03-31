<%@ page language="java" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="path" value="${pageContext.request.contextPath}" scope="application"></c:set>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title></title>
	<meta http-equiv="pragma" content="no-cache">
	<meta http-equiv="cache-control" content="no-cache">
	<meta http-equiv="expires" content="0">   

	<style>
	   .mainMenu {FONT-WEIGHT: bold; FONT-SIZE: 18px; CURSOR: hand; COLOR: #0572EF;font-weight: 700;font-family: courier;}
	</style>

    <script type="text/javascript">
	    function logout()
		{
		   if(confirm("确定要退出本系统吗??"))
		   {
			   window.parent.location="${path}/login.jsp";
		   }
		}
	</script>
  </head>
  
  
  
<body>
 <div class="col-md-2 col-sm-2" style="padding-left:0px;padding-right:0px">
<TABLE cellSpacing=0 cellPadding=0 style="width: 97.5%" border=0>
  <TR>
    <TD style="width: 7%"><IMG src="${path}/images/new_005.jpg" border=0></TD>
    <TD><IMG src="${path}/images/new_006.jpg" border=0 style="width: 100%" height=35> <B></B> </TD>
    <TD style="width: 5%"><IMG src="${path}/images/new_007.jpg" border=0></TD>
  </TR>
</TABLE>

<TABLE height=500 cellSpacing=0 style="width: 97.5%" cellPadding=0 border=0>
  <TR>
    <TD style="width: 7%" background=${path}/images/new_008.jpg></TD>
    <TD vAlign=top bgColor=#ffffff>
      <TABLE>
        <!--  -->
 
        <!--  -->
        <TR><TD class=mainMenu>用户管理</TD></TR>
        <TR><TD height=10></TD></TR>
        <TR>
          <TD>
            <TABLE cellSpacing=0 cellPadding=2 width=155 align=center border=0>
              <%-- <TR><TD class=menuSmall><A class=style2 href="${path}/admin/adduser.jsp">－ 增加用户</A></TD></TR> --%>
              <TR><TD class=menuSmall><A class=style2 href="${path}/user/list">－ 修改删除</A></TD></TR>          
			</TABLE>
		  </TD>
		</TR>
        <TR><TD height=15></TD></TR><TR>  
        <!--  -->  
      
        <!--  --> 
        <TR><TD class=mainMenu>订单管理</TD></TR>
         <TR><TD height=10></TD></TR>
        <TR>
          <TD>
            <TABLE cellSpacing=0 cellPadding=2 width=155 align=center border=0>
              <TR><TD class=menuSmall><A class=style2 href="${path}/admin/addorder.jsp">－新增订单</A></TD></TR>
              <TR><TD class=menuSmall><A class=style2 href="${path}/index/aList">－修改删除</A></TD></TR>
			</TABLE>
		  </TD>
		</TR>
       <TR><TD height=15></TD></TR><TR>
       
        <!--  --> 
        <TR><TD class=mainMenu>动态管理</TD></TR>
         <TR><TD height=10></TD></TR>
        <TR>
          <TD>
            <TABLE cellSpacing=0 cellPadding=2 width=155 align=center border=0>
              <TR><TD class=menuSmall><A class=style2 href="${path}/index/ainfo">－动态删除</A></TD></TR>
			</TABLE>
		  </TD>
		</TR>
       <TR><TD height=15></TD></TR><TR>  
        
        <!--  --> 
        <TR><TD class=mainMenu>体验管理</TD></TR>
         <TR><TD height=10></TD></TR>
        <TR>
          <TD>
            <TABLE cellSpacing=0 cellPadding=2 width=155 align=center border=0>
              <TR><TD class=menuSmall><A class=style2 href="${path}/index/atiyan">－体验删除</A></TD></TR>
			</TABLE>
		  </TD>
		</TR>
       <TR><TD height=15></TD></TR><TR>  
        
      </TABLE>
    </TD>
    <TD style="width: 7%" background=${path}/images/new_009.jpg></TD></TR>
</TABLE>
</div>
</body>
<script>
//window.location="${pageContext.request.contextPath}/admin/sitenews/sitenewsAdd.jsp";
</script>
</html>
