<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/login.jsp,v 1.3 2004/10/08 13:55:01 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.3 $
 - $Date: 2004/10/08 13:55:01 $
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
<%@ page import="net.myvietnam.mvncore.util.DateUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>

<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Anmeldung</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<%@ include file="header.jsp"%>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    pw2md5(document.submitform.MemberMatkhau, document.submitform.md5pw);
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}
function ValidateForm() {
  if (isBlank(document.submitform.MemberName, "Benutzername")) return false;
  if (isBlank(document.submitform.MemberMatkhau, "Passwort")) return false;
  //Check Password's length
  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("Ihr Passwort ist zu kurz (mindestens 3 Zeichen erforderlich).");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  return true;
}
</script>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Anmeldung
    </td>
  </tr>
</table>
<br/>

<%
String errorMessage = ParamUtil.getAttribute(request, "Reason");
%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
<tr class="pagedesc">
  <td>
<% if (errorMessage.length() > 0) { %>
    Nachricht: <span class="warning"><%=errorMessage%></span><br>
<% } %>
    Sie müssen sich registriert haben, bevor Sie sich anmelden können.<br>
    <%--
    Falls Sie noch kein Benutzerkonto haben, klicken Sie hier um sich zu <a href="registermember" class="command">registrieren</a>.<br/>
    Falls Sie Ihr Benutzerkonto noch nicht aktiviert haben, können Sie hier <a href="sendactivationcode" class="command">Ihr Benutzerkonto aktivieren</a>.<br/>
    --%>
    Falls Sie das Cookie löschen wollen, können Sie hier <a href="deletecookieprocess" class="command">Ihr Cookie löschen</a>.<br/>
    <b>Ich habe mein Passwort vergessen!</b> <a href="iforgotpasswords" class="command">Hier klicken!</a>
  </td>
</tr>
</table>
<br/>
<form action="loginprocess" method="post" name="submitform">
<input type="hidden" name="FromLoginPage" value="true">
<input type="hidden" name="md5pw" value="">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Bitte geben Sie Ihren Benutzernamen und Ihr Passwort zur Anmeldung ein:</td>
  </tr>
  <tr class="trow1">
    <td width="30%">Benutzername</td>
    <td><input type="text" name="MemberName" value="<%=ParamUtil.getAttribute(request, "MemberName")%>"></td>
  </tr>
  <tr class="trow2">
    <td>Passwort</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>Automatisch anmelden</td>
    <td><input type="checkbox" name="AutoLogin" value="yes" class="noborder"> Ja, automatisch anmelden für
    <%
    int secondsInDay = DateUtil.DAY / 1000;
    %>
    <select name="AutoLoginExpire" size="1">
      <option value="<%=secondsInDay%>">1 Tag</option>
      <option value="<%=secondsInDay * 7%>">1 Woche</option>
      <option value="<%=secondsInDay * 30%>" selected>1 Monat</option>
      <option value="<%=secondsInDay * 90%>">3 Monate</option>
      <option value="<%=secondsInDay * 365%>">1 Jahr</option>
    </select>
    </td>
  </tr>
  --%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <%if (MVNForumConfig.getEnableLogin()) {%>
      <input type="button" name="submitbutton" value="Anmelden" onclick="javascript:SubmitForm();" class="mainoption">
      <%} else {%>
      <span class="warning"><b>Anmeldefunktion derzeit deaktiviert</b><span>
      <%}%>
    </td>
  </tr>
</table>
</form>

<script language="JavaScript" type="text/javascript">
<!--
    document.submitform.MemberName.focus();
//-->
</script>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
