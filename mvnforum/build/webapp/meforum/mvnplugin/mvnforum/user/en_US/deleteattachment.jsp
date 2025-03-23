<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/deleteattachment.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
                 com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Confirm delete Attachment</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    <%if (MVNForumConfig.getEnablePassword()) {%>
    pw2md5(document.submitform.MemberMatkhau, document.submitform.md5pw);
    <%}%>
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  <%if (MVNForumConfig.getEnablePassword()) {%>
  if (isBlank(document.submitform.MemberMatkhau, "Your current password")) return false;
  if ( document.submitform.MemberMatkhau.value.length < 3 ) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  <%}%>
  return true;
}
</script>

<%
AttachmentBean attachmentBean = (AttachmentBean)request.getAttribute("AttachmentBean");
PostBean postBean = (PostBean)request.getAttribute("PostBean");

ForumCache forumCache = ForumCache.getInstance();
int forumID = postBean.getForumID();
String forumName = forumCache.getBean(forumID).getForumName();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">List all forums</a>&nbsp;&raquo;&nbsp;
    Forum: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    Confirm delete Attachment: <%=attachmentBean.getAttachFilename()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning">
    <%if (MVNForumConfig.getEnablePassword()) {%>You are about to delete this attachment. Are you sure you want to delete it? Please review this attachment information below before you delete it. If you do want to delete this attachment, please enter your current password to confirm.<%}else{%>You are about to delete this attachment. Are you sure you want to delete it? Please review this attachment information below before you delete it.<%}%>
    </td>
  </tr>
</table>
<br/>
<form action="deleteattachmentprocess" method="post" name="submitform">
<input type="hidden" name="attach" value="<%=attachmentBean.getAttachID()%>">
<input type="hidden" name="offset" value="<%=ParamUtil.getParameter(request, "offset")%>">
<input type="hidden" name="md5pw" value="">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Please review this attachment before you delete it:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Post Topic</td>
    <td><%=MyUtil.filterTopic(postBean,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Attachment Filename</td>
    <td><%=attachmentBean.getAttachFilename()%> (<%=attachmentBean.getAttachFileSize()%> bytes)</td>
  </tr>
  <tr class="trow1">
    <td valign="top">Attachment Description</td>
    <td><%=MyUtil.filter(attachmentBean.getAttachDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Mime Type</td>
    <td><%=attachmentBean.getAttachMimeType()%></td>
  </tr>
  <%if (MVNForumConfig.getEnablePassword()) {%>
  <tr class="trow1">
    <td>Your current password</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%}%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="Yes, I want to delete this attachment" onclick="javascript:SubmitForm();" class="mainoption">
    <input type="reset" value="No, take me back" onclick="javascript:history.back(1)" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
