<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/assignforumtogroup.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.admin.*" %>
<%@ page import="com.mvnforum.auth.AbstractPermission" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Assign Forum to Group </title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">

<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (document.submitform.forum.value == '') {
    alert("Please choose a forum to continue.");
    return false;
  }
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<%
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();

GroupsBean groupBean = (GroupsBean)request.getAttribute("GroupsBean");
Collection groupForumBeans = (Collection) request.getAttribute("GroupForumBeans");
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
      <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
      <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
      <a class="nav" href="groupmanagement">Group Management</a>&nbsp;&raquo;&nbsp;
      Group: <a class="nav" href="viewgroup?group=<%=groupBean.getGroupID()%>"><%=groupBean.getGroupName()%></a>&nbsp;&raquo;&nbsp;
      Assign Forum to Group
    </td>
  </tr>
</table>
<br/>

<form action="editgroupforumpermission" name="submitform" method="get">
<input type="hidden" name="group" value="<%=groupBean.getGroupID()%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td width="50%" align="center">Group Name</td>
    <td width="50%" align="center">Forum</td>
  </tr>
  <tr class="trow1">
    <td align="center"><b><%=groupBean.getGroupName()%></b></td>
    <td align="center">
      <select name="forum" class="liteoption">
        <option value="">Choose Forum</option>
<%
for (Iterator catIter = catBeans.iterator(); catIter.hasNext(); ) {
    CategoryBean catBean = (CategoryBean)catIter.next();
    int catID = catBean.getCategoryID();
    int forumsInCurrentCat = forumCache.getNumberOfBeans(catID);
    if (forumsInCurrentCat == 0) continue; %>
        <option value=""></option>
        <option value=""><%=MyUtil.filterCategoryName(catBean,onlineUser)%></option>
        <option value="">---------------------------------</option>
    <%
    for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIter.next();
        if (forumBean.getCategoryID() != catID) continue;
        if (permission.canReadPost(forumBean.getForumID())) { %>
        <option value="<%=forumBean.getForumID()%>">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
<%      } //if
    } // for forum
}// for category %>
      </select>
    </td>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Choose Forum" onClick="JavaScript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Current Permissions for group "<%=groupBean.getGroupName()%>":</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td width="60%">Forum Name</td>
    <td width="40%" align="center">Permission</td>
  </tr>
  <tr class="tcat">
    <td colspan="2" align="center"><b>Combined Permissions</b></td>
  </tr>
<%
  int rowIndex = 0;
  boolean hasCombinedPerms = false;
  int[] allCombinedPerms = AbstractPermission.forumCombinedPermissionArray;
  for (int i = 0; i < allCombinedPerms.length; i++) {
    int perm = allCombinedPerms[i];
    for (Iterator iterator = groupForumBeans.iterator(); iterator.hasNext(); ) {
      GroupForumBean groupForumBean = (GroupForumBean)iterator.next();
      if (groupForumBean.getPermission() == perm) {
        hasCombinedPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><%=forumCache.getBean(groupForumBean.getForumID()).getForumName()%></td>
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
  boolean hasIndividualPerms = false;
  int[] allIndividualPerms = AbstractPermission.globalIndividualPermissionArray;
  for (int i = 0; i < allIndividualPerms.length; i++) {
    int perm = allIndividualPerms[i];
    for (Iterator iterator = groupForumBeans.iterator(); iterator.hasNext(); ) {
      GroupForumBean groupForumBean = (GroupForumBean)iterator.next();
      if (groupForumBean.getPermission() == perm) {
        hasIndividualPerms = true;
%>
  <tr class="trow<%=(rowIndex++)%2 + 1%>">
    <td><%=forumCache.getBean(groupForumBean.getForumID()).getForumName()%></td>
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
