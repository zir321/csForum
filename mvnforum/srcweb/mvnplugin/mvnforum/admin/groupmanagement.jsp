<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/groupmanagement.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.MVNForumConstant" %>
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

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    Group Management
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    <strong>Group Management</strong> is where you can manage all aspects of your groups.<br/>
    Choose below tasks to continue:<br/>
    <a href="addgroup" class="command">Add new Group</a><br/>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Group Name/Description</td>
    <td align="center">Owners</td>
    <td align="center">Members</td>
    <td align="center">Edit</td>
    <td align="center">Delete</td>
  </tr>
<%
Collection groupBeans = (Collection) request.getAttribute("GroupsBeans");

boolean odd = false;
for (Iterator iterator = groupBeans.iterator(); iterator.hasNext(); ) {
    odd = !odd;
    GroupsBean row = (GroupsBean)iterator.next();
    int groupID = row.getGroupID();
%>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td>
      <a class="command" href="viewgroup?group=<%=groupID%>"><%=row.getGroupName()%></a>
      <br><%=row.getGroupDesc()%>
    </td>
    <td align="center">
        <%
        if (groupID <= MVNForumConstant.LAST_RESERVED_GROUP_ID) {
            out.print("N/A");
        } else {//normal group
            if (row.getGroupOwnerID() == 0) {
               out.print("No Owner for this Group");
            } else {
                out.print(row.getGroupOwnerName());
            }
        }
        %>
    </td>
    <td align="center" nowrap>
      <% if (groupID == MVNForumConstant.GROUP_ID_OF_REGISTERED_MEMBERS) {/*"Registered Members" group*/ %>
      <a class="command" href="usermanagement"><%=row.getGroupMemberCount()%></a>
      <% } else if (groupID <= MVNForumConstant.LAST_RESERVED_GROUP_ID) {/*other reserved groups*/ %>
      N/A
      <% } else {/*normal group*/ %>
      <a class="command" href="listmembergroup?group=<%=groupID%>"><%=row.getGroupMemberCount()%></a>
      <%}%>
    </td>
    <td align="center">
      <a class="command" href="viewgroup?group=<%=groupID%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/edit.gif" border="0" alt="Edit Group: <%=row.getGroupName()%>"></a>
    </td>
    <td align="center">
      <% if (groupID <= MVNForumConstant.LAST_RESERVED_GROUP_ID) { %>
      N/A
      <% } else {/*regular non-reserved group*/ %>
      <a class="command" href="deletegroup?group=<%=groupID%>">Delete</a>
      <% } %>
    </td>
  </tr>
<%
}//for
if (groupBeans.size() == 0) {
%>
  <tr class="trow1"><td colspan="5" align="center"><b>There are no groups.</b></td></tr>
<%
}
%>
</table>

<br/>
<%@ include file="footer.jsp"%>

</body>
</html>
