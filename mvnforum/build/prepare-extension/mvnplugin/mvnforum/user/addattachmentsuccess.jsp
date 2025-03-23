<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/addattachmentsuccess.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
 - $Author: Behravan $
 - $Revision: 1.1 $
 - $Date: 2004/09/13 10:03:46 $
 -
 - ====================================================================
 -
 - Copyright (C) 2002-2004 by MyVietnam.net
 -
 - This program is free software; you can redistribute it and/or
 - modify it under the terms of the GNU General Public License
 - as published by the Free Software Foundation; either version 2
 - of the License, or any later version.
 -
 - All copyright notices regarding mvnForum MUST remain intact
 - in the scripts and in the outputted HTML.
 - The "powered by" text/logo with a link back to
 - http://www.mvnForum.com and http://www.MyVietnam.net in the
 - footer of the pages MUST remain visible when the pages
 - are viewed on the internet or intranet.
 -
 - This program is distributed in the hope that it will be useful,
 - but WITHOUT ANY WARRANTY; without even the implied warranty of
 - MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 - GNU General Public License for more details.
 -
 - You should have received a copy of the GNU General Public License
 - along with this program; if not, write to the Free Software
 - Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 -
 - Support can be obtained from support forums at:
 - http://www.mvnForum.com/mvnforum/index
 -
 - Correspondence and Marketing Questions can be sent to:
 - info@MyVietnam.net
 -
 - @author: Minh Nguyen  minhnn@MyVietnam.net
 - @author: Mai  Nguyen  mai.nh@MyVietnam.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil,
                 com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
String forumID  = (String)ParamUtil.getAttribute(request, "ForumID");
String threadID = (String)ParamUtil.getAttribute(request, "ThreadID");
String postID   = (String)ParamUtil.getAttribute(request, "PostID");
String offset   = (String)ParamUtil.getAttribute(request, "offset");
boolean attachMore = ((Boolean)request.getAttribute("AttachMore")).booleanValue();

String viewthreadLink = "viewthread?thread=" + threadID + "&offset=" + offset;
String attachLink = "addattachment?post=" + postID + "&offset=" + offset;
String defaultLink = viewthreadLink;
if (attachMore) {
    defaultLink = attachLink;
}
%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.addattachmentsuccess.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<meta http-equiv='refresh' content='3; url=<%=defaultLink%>'>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.addattachmentsuccess.title]
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.common.success.prompt]</td>
  </tr>
<% if (attachMore) { %>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=attachLink%>">[mvnforum.common.success.go_attach_file]</a> ([mvnforum.common.success.automatic])</td>
  </tr>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=viewthreadLink%>">[mvnforum.common.success.go_current_post]</a></td>
  </tr>
<% } else { %>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=viewthreadLink%>">[mvnforum.common.success.go_current_post]</a> ([mvnforum.common.success.automatic])</td>
  </tr>
<% } %>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="listthreads?forum=<%=forumID%>">[mvnforum.common.success.go_current_forum]</a></td>
  </tr>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="index">[mvnforum.common.success.go_index]</a></td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
