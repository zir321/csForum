<%@ page import="com.mvnforum.MyUtil"%><!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">

<html>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> fatal error !!!</title>
</head>
<body>

<h2 align="center"><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> Fatal Error Message : <%=request.getAttribute("fatal_error_message")%></h2>

</body>
</html>
