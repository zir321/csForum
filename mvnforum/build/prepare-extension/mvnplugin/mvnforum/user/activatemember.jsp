<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/activatemember.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.activatemember.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.ActivateMemberForm.submitbutton.disabled=true;
    document.ActivateMemberForm.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.ActivateMemberForm.member, "[mvnforum.user.activatemember.member_id]")) return false;
  if (isBlank(document.ActivateMemberForm.activatecode, "[mvnforum.user.activatemember.activation_code]")) return false;
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.activatemember.title]
    </td>
  </tr>
</table>
<br/>

<form action="activatememberprocess" method="post" name="ActivateMemberForm">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.activatemember.prompt]</td>
  </tr>
  <tr class="trow1">
    <td width="20%">[mvnforum.user.activatemember.member_id]</td>
    <td><input type="text" name="member" value="<%=ParamUtil.getParameter(request, "member")%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.user.activatemember.activation_code]</td>
    <td><input type="text" name="activatecode" value="<%=ParamUtil.getParameter(request, "activatecode")%>"></td>
  </tr>
  <tr>
    <td class="trowfinal" colspan="2" align="center">
      <input name="submitbutton" type="button" value="[mvnforum.user.activatemember.button.account_activation]" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>

<script language="JavaScript" type="text/javascript">
<!--
    document.ActivateMemberForm.member.focus();
//-->
</script>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
