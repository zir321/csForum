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
  <title><%=MyUtil.replaceForumName("csForum")%> - Anhang löschen bestätigen</title>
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
  if (isBlank(document.submitform.MemberMatkhau, "Bitte geben Sie Ihr Passwort ein")) return false;
  if ( document.submitform.MemberMatkhau.value.length < 3 ) {
    alert("Ihr Passwort ist zu kurz (mindestens 3 Zeichen erforderlich).");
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
    <a class="nav" href="listforums">Alle Foren auflisten</a>&nbsp;&raquo;&nbsp;
    Forum: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    Anhang löschen bestätigen: <%=attachmentBean.getAttachFilename()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning">
    <%if (MVNForumConfig.getEnablePassword()) {%>Sie sind dabei diesen Anhang zu löschen. Sind Sie sicher, dass Sie ihn löschen wollen? Bitte begutachten Sie die nachfolgende Anhanginformation nochmals bevor Sie ihn löschen. Falls Sie diesen Anhang löschen wollen, geben Sie bitte Ihr derzeitiges Passwort zur Bestätigung ein.<%}else{%>[mvnforum.user.deleteattachment.guide_nopassword]<%}%>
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
    <td colspan="2">Bitte begutachten Sie diesen Anhang nochmals bevor Sie ihn löschen:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Beitragsbetreff</td>
    <td><%=MyUtil.filterTopic(postBean,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Dateiname des Anhangs</td>
    <td><%=attachmentBean.getAttachFilename()%> (<%=attachmentBean.getAttachFileSize()%> bytes)</td>
  </tr>
  <tr class="trow1">
    <td valign="top">Beschreibung des Anhangs</td>
    <td><%=MyUtil.filter(attachmentBean.getAttachDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Mime Type</td>
    <td><%=attachmentBean.getAttachMimeType()%></td>
  </tr>
  <%if (MVNForumConfig.getEnablePassword()) {%>
  <tr class="trow1">
    <td>Bitte geben Sie Ihr Passwort ein</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%}%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="Ja, ich möchte diesen Anhang löschen" onclick="javascript:SubmitForm();" class="mainoption">
    <input type="reset" value="Nein, ich möchte zurück" onclick="javascript:history.back(1)" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
