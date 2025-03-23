<%@ page import="com.mvnforum.MyUtil"%>
 <%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/addmember.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Add new User</title>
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
  if (isBlank(document.submitform.MemberName, "Member ID")) return false;
  if (isBlank(document.submitform.MemberMatkhau, "Password")) return false;

  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.submitform.MemberMatkhau.focus();
    return false;
  }

  if (isBlank(document.submitform.MemberMatkhauConfirm, "Password Confirm")) return false;
  if (document.submitform.MemberMatkhau.value!=document.submitform.MemberMatkhauConfirm.value) {
    alert("Passwords don't match.");
    return false;
  }

  if (isBlank(document.submitform.MemberEmail, "E-mail")) return false;
  if (isBlank(document.submitform.MemberEmailConfirm, "E-mail Confirm")) return false;
  if (!isEmail(document.submitform.MemberEmail, "E-mail")) return false;
  if (!isEmail(document.submitform.MemberEmailConfirm, "E-mail Confirm")) return false;
  if (document.submitform.MemberEmail.value != document.submitform.MemberEmailConfirm.value ) {
    alert("E-mails don't match.");
    return false;
  }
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
    <a class="nav" href="usermanagement">User Management</a>&nbsp;&raquo;&nbsp;
    Add new User
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
      Pre-register member here. After this pre-registration, user should edit info in My Profile
    </td>
  </tr>
</table>
<br/>

<form action="addmemberprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Please enter the following information to pre-register user</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Member ID</td>
    <td><input type="text" size="60" name="MemberName"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Password</td>
    <td><input type="password" size="60" name="MemberMatkhau"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Password Confirm (retype)</td>
    <td><input type="password" size="60" name="MemberMatkhauConfirm"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> E-mail</td>
    <td><input type="text" size="60" name="MemberEmail"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> E-mail Confirm (retype)</td>
    <td><input type="text" size="60" name="MemberEmailConfirm"></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Pre-register User" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="Reset" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

