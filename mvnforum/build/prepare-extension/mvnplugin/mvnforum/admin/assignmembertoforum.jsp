<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/assignmembertoforum.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="java.util.*,
                 com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.auth.AbstractPermission" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Assign Member To Forum</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">

<script type="text/javascript">
function SubmitForm(){
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (document.submitform.member.value == '' && document.submitform.memberid.value == '') {
    alert("Please enter MemberName or MemberID to continue.");
    return false;
  }
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<%
ForumBean forumBean = (ForumBean)request.getAttribute("ForumBean");
Collection groupForumBeans = (Collection) request.getAttribute("GroupForumBeans");
Collection memberForumBeans = (Collection)request.getAttribute("MemberForumBeans");

int[] allCombinedPerms = AbstractPermission.forumCombinedPermissionArray;
int[] allIndividualPerms = AbstractPermission.globalIndividualPermissionArray;
int rowIndex = 0;
boolean hasCombinedPerms = false;
boolean hasIndividualPerms = false;
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
      <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
      <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
      <a class="nav" href="forummanagement">Forum Management</a>&nbsp;&raquo;&nbsp;
      Forum: <%=forumBean.getForumName()%>&nbsp;&raquo;&nbsp;
      Assign Member to Forum "<%=forumBean.getForumName()%>"
    </td>
  </tr>
</table>
<br/>

<form action="editmemberforumpermission" name="submitform" method="get">
<input type="hidden" name="forum" value="<%=forumBean.getForumID()%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td width="50%" align="center">Forum Name</td>
    <td width="50%" align="center">Member</td>
  </tr>
  <tr class="trow1">
    <td align="center"><b><%=forumBean.getForumName()%></b></td>
    <td align="center">
      MemberName: <input type="text" name="member" size="30"> or<br>
      MemberID:&nbsp; <input type="text" name="memberid" size="30">
    </td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Choose Member" onClick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Current Member's Permissions in forum "<%=forumBean.getForumName()%>":</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td width="50%">Member Name</td>
    <td width="50%" align="center">Permission</td>
  </tr>
  <tr class="tcat">
    <td colspan="2" align="center"><b>Combined Permissions</b></td>
  </tr>
<%
  rowIndex = 0;
  hasCombinedPerms = false;
  for (int i = 0; i < allCombinedPerms.length; i++) {
    int perm = allCombinedPerms[i];
    for (Iterator iterator = memberForumBeans.iterator(); iterator.hasNext(); ) {
      MemberForumBean memberForumBean = (MemberForumBean)iterator.next();
      if (memberForumBean.getPermission() == perm) {
        hasCombinedPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><b><%=memberForumBean.getMemberBean().getMemberName()%></b></td>
    <td align="center"><%=AbstractPermission.getDescription(perm)%></td>
  </tr>
<%
      }//if
    }//for
  }
  if (!hasCombinedPerms) {
%>
  <tr class="trow1">
    <td colspan="2" align="center"><b>No Combined Permissions</b></td>
  </tr>
<% } %>
  <tr class="tcat">
    <td colspan="2" align="center"><b>Individual Permissions</b></td>
  </tr>
<%
  rowIndex = 0;
  hasIndividualPerms = false;
  for (int i = 0; i < allIndividualPerms.length; i++) {
    int perm = allIndividualPerms[i];
    for (Iterator iterator = memberForumBeans.iterator(); iterator.hasNext(); ) {
      MemberForumBean memberForumBean = (MemberForumBean)iterator.next();
      if (memberForumBean.getPermission() == perm) {
        hasIndividualPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><b><%=memberForumBean.getMemberBean().getMemberName()%></b></td>
    <td align="center"><%=AbstractPermission.getDescription(perm)%></td>
  </tr>
<%
      }
    }
  }
  if (!hasIndividualPerms) {
%>
  <tr class="trow1">
    <td colspan="2" align="center"><b>No Individual Permissions</b></td>
  </tr>
<% } %>
</table>

<br/><br/>
<table width="95%" align="center">
  <tr>
    <td class="hightlight">Current Group's Permissions in forum "<%=forumBean.getForumName()%>":</td>
  </tr>
  <tr>
    <td class="hightlight"><a href="assigngrouptoforum?forum=<%=forumBean.getForumID()%>" class="command">Assign Group to this forum</a></td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td width="50%">Group Name</td>
    <td width="50%" align="center">Permission</td>
  </tr>
  <tr class="tcat">
    <td colspan="2" align="center"><b>Combined Permissions</b></td>
  </tr>
<%
  rowIndex = 0;
  hasCombinedPerms = false;
  for (int i = 0; i < allCombinedPerms.length; i++) {
    int perm = allCombinedPerms[i];
    for (Iterator iterator = groupForumBeans.iterator(); iterator.hasNext(); ) {
      GroupForumBean groupForumBean = (GroupForumBean)iterator.next();
      if (groupForumBean.getPermission() == perm) {
        hasCombinedPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><b><%=groupForumBean.getGroupsBean().getGroupName()%></b></td>
    <td align="center"><%=AbstractPermission.getDescription(perm)%></td>
  </tr>
<%
      }//if
    }//for
  }
  if (!hasCombinedPerms) {
%>
  <tr class="trow1">
    <td colspan="2" align="center"><b>No Combined Permissions</b></td>
  </tr>
<% } %>
  <tr class="tcat">
    <td colspan="2" align="center"><b>Individual Permissions</b></td>
  </tr>
<%
  rowIndex = 0;
  hasIndividualPerms = false;
  for (int i = 0; i < allIndividualPerms.length; i++) {
    int perm = allIndividualPerms[i];
    for (Iterator iterator = groupForumBeans.iterator(); iterator.hasNext(); ) {
      GroupForumBean groupForumBean = (GroupForumBean)iterator.next();
      if (groupForumBean.getPermission() == perm) {
        hasIndividualPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><b><%=groupForumBean.getGroupsBean().getGroupName()%></b></td>
    <td align="center"><%=AbstractPermission.getDescription(perm)%></td>
  </tr>
<%
      }
    }
  }
  if (!hasIndividualPerms) {
%>
  <tr class="trow1">
    <td colspan="2" align="center"><b>No Individual Permissions</b></td>
  </tr>
<% } %>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
