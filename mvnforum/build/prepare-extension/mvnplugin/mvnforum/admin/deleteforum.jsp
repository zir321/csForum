<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/deleteforum.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.db.*,
                 com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Confirm delete Forum</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    pw2md5(document.submitform.MemberMatkhau, document.submitform.md5pw);
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.submitform.MemberMatkhau, "Current password")) {
    return false;
  }

  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.submitform.MemberMatkhau.focus();
    return false;
  }

  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<%
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
int numberOfPendingPosts = ((Integer)request.getAttribute("NumberOfPendingPosts")).intValue();
int numberOfThreads = ((Integer)request.getAttribute("NumberOfThreads")).intValue();
int numberOfPendingThreads = ((Integer)request.getAttribute("NumberOfPendingThreads")).intValue();
ForumBean forumBean = (ForumBean)request.getAttribute("ForumBean");
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="forummanagement">Forum Management</a>&nbsp;&raquo;&nbsp;
    Confirm delete forum
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning">
    You are about to delete forum <i><b><%=forumBean.getForumName()%></b></i>. Are you sure
    you want to delete it? Please review this forum information below before you delete it.
    If you do want to delete this forum, please enter your current password to confirm.<p>
    WARNING: Delete forum will delete all the threads and posts in it.
    </td>
  </tr>
</table>
<br/>
<form action="deleteforumprocess" method="post" name="submitform">
<input type="hidden" name="forum" value="<%=forumBean.getForumID()%>">
<input type="hidden" name="md5pw" value="">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Please review this forum before you delete it:</td>
  </tr>
  <tr class="trow1">
    <td width="30%">Forum Name:</td>
    <td><%=forumBean.getForumName()%></td>
  </tr>
  <tr class="trow2">
    <td>Forum Description:</td>
    <td><%=forumBean.getForumDesc()%></td>
  </tr>
  <tr class="trow1">
    <td>Total Threads in this Forum:</td>
    <td class="messageTextBold"><%=numberOfThreads%></td>
  </tr>
  <tr class="trow2">
    <td>Total Posts in this Forum:</td>
    <td class="messageTextBold"><%=numberOfPosts%></td>
  </tr>
  <tr class="trow1">
    <td>Total Pending Threads in this Forum:</td>
    <td class="messageTextBold"><%=numberOfPendingThreads%></td>
  </tr>
  <tr class="trow2">
    <td>Total Pending Posts in this Forum:</td>
    <td class="messageTextBold"><%=numberOfPendingPosts%></td>
  </tr>
  <tr class="trow1">
    <td width="30%">Please enter your current password:</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="Yes, I want to delete this forum" onclick="javascript:SubmitForm();" class="mainoption">
    <input type="reset" value="No, take me back" onclick="javascript:history.back(1)" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
