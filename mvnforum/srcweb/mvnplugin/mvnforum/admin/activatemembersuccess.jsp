<%@ page import="com.mvnforum.MyUtil"%>
 <%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/activatemembersuccess.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
 - @author: Igor Manic   imanic@users.sourceforge.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>

<% int viewingMemberID = ((Integer)request.getAttribute("MemberID")).intValue(); %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Member Activation has been reset successfully</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<meta http-equiv='refresh' content='3; url=viewmember?memberid=<%=viewingMemberID%>'>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="usermanagement">User Management</a>&nbsp;&raquo;&nbsp;
    Member Activation has been reset successfully
    </td>
  </tr>
</table>
<br/>


<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Please choose following links to continue:</td>
  </tr>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="viewmember?memberid=<%=viewingMemberID%>">Return to View Member</a> (Automatic in 3 seconds)</td>
  </tr>
  <tr class="trow2">
    <td><b>&raquo;&nbsp;</b><a class="command" href="usermanagement">Return to User Management</a></td>
  </tr>
  <tr class="trow1">
    <td><b>&raquo;&nbsp;</b><a class="command" href="index">Return to Admin Control Panel</a></td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
