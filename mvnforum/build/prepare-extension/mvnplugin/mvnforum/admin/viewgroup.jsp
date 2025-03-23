<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/viewgroup.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.db.*,
                 com.mvnforum.MyUtil"%>
<%@ page import="com.mvnforum.MVNForumConstant"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - View Group</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
GroupsBean objGroupsBean = (GroupsBean)request.getAttribute("GroupsBean");
int groupID = objGroupsBean.getGroupID();
String groupName = objGroupsBean.getGroupName();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="groupmanagement">Group Management</a>&nbsp;&raquo;&nbsp;
    Group "<%=groupName%>"
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    You can change many aspects of your group (<b><%=groupName%></b>) here,
    including edit group info,
    change owner for this group or add/remove members to/from this group.<br/>
    Choose below tasks to continue:<br/>
    <a href="editgroupinfo?group=<%=groupID%>" class="command">Edit Group Information</a><br/>
    <a href="editgrouppermission?group=<%=groupID%>" class="command">Edit Global Group Permissions</a><br/>
    <a href="assignforumtogroup?group=<%=groupID%>" class="command">Edit Forum-Specific Group Permissions</a><br/>
    <a href="javascript:alert('Not implemented yet.');" class="command">Change Group Option</a><br/>
<%if (groupID > MVNForumConstant.LAST_RESERVED_GROUP_ID) {%>
    <a href="editgroupowner?group=<%=groupID%>" class="command">Change Group Owner</a><br/>
    <a href="addmembergroup?group=<%=groupID%>" class="command">Add Member to Group</a><br/>
    <a href="listmembergroup?group=<%=groupID%>" class="command">List Members in this Group</a><br/>
    <a href="deletegroup?group=<%=groupID%>" class="command">Delete this Group <span class="warning">[Warning!!!]</span></a><br/>
<%}%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Your current group information:</td>
  </tr>
  <tr class="trow1">
    <td valign="top" width="200">Group Name:</td>
    <td><b><%=groupName%></b></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Description:</td>
    <td><%=objGroupsBean.getGroupDesc()%></td>
  </tr>
  <tr class="trow1">
    <td valign="top">Owner Name:</td>
    <td>
      <%if (groupID <= MVNForumConstant.LAST_RESERVED_GROUP_ID) {
            out.print("N/A");
        } else {//normal group
            if (objGroupsBean.getGroupOwnerID() == 0) {
                out.print("No Owner for this Group.");
            } else {
                out.print(objGroupsBean.getGroupOwnerName());
            }
        }%>
    </td>
  </tr>
  <tr class="trow2">
    <td valign="top">Creation Date:</td>
    <td><%=onlineUser.getGMTTimestampFormat(objGroupsBean.getGroupCreationDate())%></td>
  </tr>
  <tr class="trow1">
    <td valign="top">Last Modified Date:</td>
    <td><%=onlineUser.getGMTTimestampFormat(objGroupsBean.getGroupModifiedDate())%></td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

