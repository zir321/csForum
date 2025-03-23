<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/listmembergroup.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
                 com.mvnforum.MyUtil"%>
<%@ page import="com.mvnforum.db.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Group Management</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
GroupsBean groupBean = (GroupsBean)request.getAttribute("GroupsBean");
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="groupmanagement">Group Management</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="viewgroup?group=<%=groupBean.getGroupID()%>"><%=groupBean.getGroupName()%></a>&nbsp;&raquo;&nbsp;
    List Members
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    This is where you can view all members currently belong to this group.
    You can also remove member from this group (remove member from group
    does not mean delete member from the system).<br/>
    Choose below tasks to continue:<br/>
    <a href="addmembergroup?group=<%=groupBean.getGroupID()%>" class="command">Add Member to this Group</a><br/>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td align="center">Member Name</td>
    <td align="center">Is Owner</td>
    <td align="center">Privilege</td>
    <td align="center">Remove from Group</td>
  </tr>
<%
Collection objMemberGroupBeans = (Collection)request.getAttribute("MemberGroupBeans");

int ownerID = groupBean.getGroupOwnerID();
boolean odd = false;
for (Iterator iterator = objMemberGroupBeans.iterator(); iterator.hasNext(); ) {
    odd = !odd;
    MemberGroupBean objMemberGroupBean = (MemberGroupBean)iterator.next();
%>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td><a class="memberName" href="viewmember?memberid=<%=objMemberGroupBean.getMemberID()%>"><%=objMemberGroupBean.getMemberName()%></a></td>
    <td align="center">
      <% if (objMemberGroupBean.getMemberID() == ownerID) {%>
        <font color="#008000">Yes</font>
      <% } %>
    </td>
    <td align="center">
      <%=objMemberGroupBean.getPrivilege()%>
    </td>
    <td align="center">
      <a href="deletemembergroupprocess?memberid=<%=objMemberGroupBean.getMemberID()%>&group=<%=groupBean.getGroupID()%>" class="command">Remove</a>
    </td>
  </tr>
<%
}//for
if (objMemberGroupBeans.size() == 0) { %>
  <tr class="trow1"><td colspan="4" align="center"><b>There are no members in this group.</b></td></tr>
<% } //if%>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
