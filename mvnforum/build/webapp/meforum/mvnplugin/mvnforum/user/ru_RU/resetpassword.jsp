<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/resetpassword.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Форма сброса пароля</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script type="text/javascript">
function SubmitForm(){
  if (ValidateForm() ==true ){
    document.ResetPasswordForm.submitbutton.disabled=true;
    document.ResetPasswordForm.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.ResetPasswordForm.member, "Ваш ID")) return false;
  if (isBlank(document.ResetPasswordForm.temppassword, "Ваш временный пароль")) return false;

  if (document.ResetPasswordForm.temppassword.value.length < 3) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.ResetPasswordForm.temppassword.focus();
    return false;
  }

  if (isBlank(document.ResetPasswordForm.MemberMatkhau, "Новый пароль")) return false;
  if (document.ResetPasswordForm.MemberMatkhau.value.length < 3) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.ResetPasswordForm.MemberMatkhau.focus();
    return false;
  }
  if (isBlank(document.ResetPasswordForm.MemberMatkhauConfirm, "Подтвердить новый пароль")) return false;
  if (document.ResetPasswordForm.MemberMatkhau.value!=document.ResetPasswordForm.MemberMatkhauConfirm.value) {
    alert("Подтвердить новый пароль [mvnforum.common.js.prompt.notmatch]");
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Форма сброса пароля
    </td>
  </tr>
</table>
<br/>

<form action="resetpasswordprocess" method="post" name="ResetPasswordForm">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Введите новый пароль:</td>
  </tr>
  <tr class="trow1">
    <td width="20%">Ваш ID</td>
    <td><input type="text" name="member" value="<%=ParamUtil.getParameter(request, "member")%>"></td>
  </tr>
  <tr class="trow1">
    <td>Ваш временный пароль</td>
    <td><input type="text" name="temppassword" value="<%=ParamUtil.getParameter(request, "temppassword")%>"></td>
  </tr>
  <tr class="trow2">
    <td width="40%">Новый пароль</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <tr class="trow1">
    <td>Подтвердить новый пароль</td>
    <td><input type="password" name="MemberMatkhauConfirm"></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input name ="submitbutton" type="button" value="Сбросить мой пароль" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>

<script language="JavaScript" type="text/javascript">
<!--
    document.ResetPasswordForm.member.focus();
//-->
</script>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
