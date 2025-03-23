<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/sendmail.jsp,v 1.2 2004/09/30 13:04:23 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.2 $
 - $Date: 2004/09/30 13:04:23 $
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
<%@ page import="com.mvnforum.MVNForumConfig,
                 com.mvnforum.MyUtil" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Send Email</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}
function ValidateForm() {
  if (isBlank(document.submitform.From, "From")) return false;
  if (!isEmail(document.submitform.From, "From")) return false;
  if (document.getElementById("MailToSelector0").checked == true) {
    if (isBlank(document.submitform.To, "To")) return false;
  }
  
  if (isBlank(document.submitform.Subject, "Subject")) return false;
  if (isBlank(document.submitform.Message, "Message")) return false;
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    Send Mail
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    This page let you send email to specific email addresses or different groups of users.
    When send to a group of members, you can use these member values for your email template:
    ${memberID} (the numberic id, eg: 1) , ${memberName} (the login id. eg: Admin) , ${memberFirstname} , ${memberLastname} , ${memberEmail}. 
    <p>
    Please see template help at <a href="http://www.freemarker.org">FreeMarker</a>
    </td>
  </tr>
</table>
<br/>

<form action="sendmailprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Send e-mail:</td>
  </tr>
  <tr class="trow1">
    <td align="right"> From:</td>
    <td>
      <input type="text" readonly name="From" value="<%=MVNForumConfig.getWebMasterEmail()%>" size="60">
    </td>
  </tr>
  <tr class="trow2" id="To">
    <td align="right" valign="top"><span class="requiredfield">*</span> To:</td>
    <td>
      <input type="radio" name="MailToSelector" value="1" id="MailToSelector1" class="noborder"> All members <br/>
      <input type="radio" name="MailToSelector" value="2" id="MailToSelector2" class="noborder"> All activated members <br/>
      <input type="radio" name="MailToSelector" value="3" id="MailToSelector3" class="noborder"> All non-activated members <br/>
      <input type="radio" name="MailToSelector" value="0" id="MailToSelector0" checked class="noborder"> Specific email addresses below <br/>
      <input type="text" name="To" size="60">
    </td>
  </tr>
  <tr class="trow1">
    <td align="right">Cc:</td>
    <td><input type="text" name="Cc" size="60"></td>
  </tr>
  <tr class="trow2">
    <td align="right">Bcc:</td>
    <td><input type="text" name="Bcc" size="60"></td>
  </tr>
  <tr class="trow1">
    <td align="right"><span class="requiredfield">*</span> Subject:</td>
    <td><input type="text" name="Subject" size="60"></td>
  </tr>
  <tr class="trow2">
    <td align="right" valign="top"><span class="requiredfield">*</span> Message:</td>
    <td><textarea cols="60" rows="15" name="Message"></textarea></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Send mail" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="reset" value="Reset" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
