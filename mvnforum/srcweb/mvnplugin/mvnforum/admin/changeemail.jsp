<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/changeemail.jsp,v 1.1 2004/10/08 13:55:02 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.1 $
 - $Date: 2004/10/08 13:55:02 $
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
                 com.mvnforum.db.MemberBean,
                 com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Change Member Email</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<script type="text/javascript">
function SubmitForm(){
  if (ValidateForm() ==true ){
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  var field,temp;

  field=document.submitform.MemberEmail;
  temp=field.value
  if (isBlank(field, "Please enter your new email:")) return false;
  if (!isEmail(field, "Please enter your new email:")) return false;

  field=document.submitform.MemberEmailConfirm;
  if (isBlank(field, "Please enter your new email (confirm):")) return false;
  if (!isEmail(field, "Please enter your new email (confirm):")) return false;

  if (temp!=field.value){
    alert("E mail do not match.");
    return false;
  }
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>
<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>
<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="usermanagement">User Management</a>&nbsp;&raquo;&nbsp;
    Member: <a class="nav" href="viewmember?memberid=<%=memberBean.getMemberID()%>"><%=memberBean.getMemberName()%></a>&nbsp;&raquo;&nbsp;
    Change Member Email
    </td>
  </tr>
</table>
<br/>

<form action="changeemailprocess" method="post" name="submitform">
<input type="hidden" name="md5pw" value="">
<input type="hidden" name="MemberID" value="<%=memberBean.getMemberID()%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Please enter new email</td>
  </tr>
  <tr class="trow1">
    <td width="40%">Current email</td>
    <td><%=memberBean.getMemberEmail()%></td>
  </tr>
  <tr class="trow2">
    <td>Please enter new email:</td>
    <td><input type="text" name="MemberEmail" size="40"></td>
  </tr>
  <tr class="trow1">
    <td>Please enter new email (confirm):</td>
    <td><input type="text" name="MemberEmailConfirm" size="40"></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input name="submitbutton" type="button" value="Change Email" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
