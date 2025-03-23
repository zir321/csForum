<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/editmemberforumpermission.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
                 com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.auth.AbstractPermission" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Edit Forum-Specific Member Permissions</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
ForumBean forumBean = (ForumBean)request.getAttribute("ForumBean");
int[] currentPerms = (int[])request.getAttribute("CurrentPermissions");
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="usermanagement">User Management</a>&nbsp;&raquo;&nbsp;
    Member: <a class="nav" href="viewmember?memberid=<%=memberBean.getMemberID()%>"><%=memberBean.getMemberName()%></a>&nbsp;&raquo;&nbsp;
    Edit Forum-Specific Member Permissions
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Edit Forum-Specific Member Permissions</td>
  </tr>
  <tr class="trow1">
    <td width="30%">Current Member:</td>
    <td><b><%=memberBean.getMemberName()%></b></td>
  </tr>
  <tr class="trow2">
    <td width="30%">Current Forum:</td>
    <td><b><%=forumBean.getForumName()%></b></td>
  </tr>
</table>
<br/>
<form action="updatememberforumpermission" method="post">
<input type="hidden" name="memberid" value="<%=memberBean.getMemberID()%>">
<input type="hidden" name="forum" value="<%=forumBean.getForumID()%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Permissions</td>
    <td width="20%" align="center">Current Status</td>
    <td width="20%" align="center">Add</td>
    <td width="20%" align="center">Remove</td>
  </tr>
  <tr class="tcat">
    <td colspan="4" align="center"><b>Combined Permissions</b></td>
  </tr>
<%
int[] allCombinedPerms = AbstractPermission.forumCombinedPermissionArray;

for (int i = 0; i < allCombinedPerms.length; i++) {
    int perm = allCombinedPerms[i];

    boolean havePerm = false;
    for (int j = 0; j < currentPerms.length; j++) {
        if (currentPerms[j] == perm) {
            havePerm = true;
            break;
        }
    }
%>
  <tr class="trow<%=(i % 2) + 1%>">
    <td nowrap><%=AbstractPermission.getDescription(perm)%></td>
    <% if (havePerm == true) {%>
    <td align="center"><font color="#008000">Yes</font></td>
    <td align="center"></td>
    <td align="center"><input type="checkbox" name="remove" value="<%=perm%>" class="noborder"></td>
    <% } else {%>
    <td align="center"><font color="#FF0080">No</font></td>
    <td align="center"><input type="checkbox" name="add" value="<%=perm%>" class="noborder"></td>
    <td align="center"></td>
    <% }%>
  </tr>
<%
} //for
%>
  <tr class="tcat">
    <td colspan="4" align="center"><b>Individual Permissions</b></td>
  </tr>
<%
int[] allIndividualPerms = AbstractPermission.forumIndividualPermissionArray;

for (int i = 0; i < allIndividualPerms.length; i++) {
    int perm = allIndividualPerms[i];

    boolean havePerm = false;
    for (int j = 0; j < currentPerms.length; j++) {
        if (currentPerms[j] == perm) {
            havePerm = true;
            break;
        }
    }
%>
  <tr class="trow<%=(i % 2) + 1%>">
    <td nowrap><%=AbstractPermission.getDescription(perm)%></td>
    <% if (havePerm == true) {%>
    <td align="center"><font color="#008000">Yes</font></td>
    <td align="center"></td>
    <td align="center"><input type="checkbox" name="remove" value="<%=perm%>" class="noborder"></td>
    <% } else {%>
    <td align="center"><font color="#FF0080">No</font></td>
    <td align="center"><input type="checkbox" name="add" value="<%=perm%>" class="noborder"></td>
    <td align="center"></td>
    <% }%>
  </tr>
<%
} //for
%>
  <tr class="trowfinal">
    <td colspan="2"></td>
    <!--
    DO NOT use onclick="disabled=true; submit();" with 2 button below, because it will remove the 'name' attribute
    -->
    <td align="center"><input type="submit" name="btnAdd" value="Add" class="mainoption"></td>
    <td align="center"><input type="submit" name="btnRemove" value="Remove" class="mainoption"></td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
