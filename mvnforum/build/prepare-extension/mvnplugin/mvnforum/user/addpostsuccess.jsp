<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/addpostsuccess.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.db.PostBean" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
PostBean postBean = (PostBean)request.getAttribute("PostBean");
String forumID  = ParamUtil.getAttribute(request, "ForumID");
String threadID = ParamUtil.getAttribute(request, "ThreadID");
String postID = ParamUtil.getAttribute(request, "PostID");
String offset   = "0";// we cannot know the offset, so set it to 0 (first page)
boolean attachMore = ((Boolean)request.getAttribute("AttachMore")).booleanValue();
boolean addFavoriteThread = ((Boolean)request.getAttribute("AddFavoriteParentThread")).booleanValue();
boolean addWatchThread = ((Boolean)request.getAttribute("AddWatchParentThread")).booleanValue();
boolean isPendingThread = ((Boolean)request.getAttribute("IsPendingThread")).booleanValue();

String viewthreadLink = "viewthread?thread=" + threadID + "&lastpage=yes";
String viewthreadDesc = "[mvnforum.common.success.go_new_post]";
String attachLink = "addattachment?post=" + postID + "&offset=" + offset;
String defaultLink = viewthreadLink;
if (attachMore) {
    defaultLink = attachLink;
}
boolean goAutomatically = ( (postBean.getPostStatus()!=PostBean.POST_STATUS_DISABLED) && (isPendingThread==false) );
if (goAutomatically == false) {
    viewthreadLink = "viewthread?thread=" + threadID;
    viewthreadDesc = "[mvnforum.common.success.go_current_thread]";
}
%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.addpostsuccess.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<% if (goAutomatically) { %>
<meta http-equiv='refresh' content='3; url=<%=defaultLink%>'>
<% } %>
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
    [mvnforum.user.addpostsuccess.title]
    </td>
  </tr>
</table>
<br/>

<% if (goAutomatically == false) { %>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>[mvnforum.user.addpostsuccess.moderation_waiting]</td>
  </tr>
</table>
<br/>
<% } %>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.common.success.prompt]</td>
  </tr>
<% boolean odd = true; %>
<% if (attachMore) { %>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=attachLink%>">[mvnforum.common.success.go_attach_file]</a> <% if (goAutomatically) { %>([mvnforum.common.success.automatic])<% } %></td>
  </tr>
  <% if (isPendingThread==false) { %>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=viewthreadLink%>"><%=viewthreadDesc%></a></td>
  </tr>
  <% } %>
  <% odd = true; %>
<% } else { %>
  <% if (isPendingThread==false) { %>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="<%=viewthreadLink%>"><%=viewthreadDesc%></a> <% if (goAutomatically) { %>([mvnforum.common.success.automatic])<% } %></td>
  </tr>
  <% } %>
  <% odd = false; %>
<% } %>
<% if (addFavoriteThread) { %>
  <% if (odd) { %>
  <tr class="trow1">
  <% } else { %>
  <tr class="trow2">
  <% } %>
    <td><b>&raquo;&nbsp;</b><a class="command" href="myfavoritethread">[mvnforum.common.success.go_myfavoritethread]</a></td>
  </tr>
  <% odd = !odd; %>
<% } %>
<% if (addWatchThread) { %>
  <% if (odd) { %>
  <tr class="trow1">
  <% } else { %>
  <tr class="trow2">
  <% } %>
    <td><b>&raquo;&nbsp;</b><a class="command" href="mywatch">[mvnforum.common.success.go_mywatch]</a></td>
  </tr>
  <% odd = !odd; %>
<% } %>
<% if (odd) { %>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="listthreads?forum=<%=request.getAttribute("ForumID")%>">[mvnforum.common.success.go_current_forum]</a></td>
  </tr>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="index">[mvnforum.common.success.go_index]</a></td>
  </tr>
<% } else { %>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="listthreads?forum=<%=request.getAttribute("ForumID")%>">[mvnforum.common.success.go_current_forum]</a></td>
  </tr>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="index">[mvnforum.common.success.go_index]</a></td>
  </tr>
<% } %>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

