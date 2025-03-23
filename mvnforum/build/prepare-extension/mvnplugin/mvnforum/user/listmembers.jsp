<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/listmembers.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>

<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.listmembers.title]</title>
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.listmembers.title]
    </td>
  </tr>
</table>
<br/>

<%
String sort  = ParamUtil.getParameter(request, "sort");
String order = ParamUtil.getParameter(request, "order");
if (sort.length() == 0) sort = "MemberCreationDate";
if (order.length() == 0) order = "DESC";

Collection memberBeans = (Collection) request.getAttribute("MemberBeans");
int totalMembers = ((Integer)request.getAttribute("TotalMembers")).intValue();
int memberPostsPerPage = onlineUser.getPostsPerPage();
%>
<pg:pager
  url="listmembers"
  items="<%= totalMembers %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.members]"; %>
<%-- keep track of preference --%>
<pg:param name="sort"/>
<pg:param name="order"/>

<table width="95%" align="center">
  <tr class="messageText">
    <td nowrap>
    <form action="listmembers">
      [mvnforum.common.sort_by]
      <select name="sort">
      <option value="MemberID" <%if (sort.equals("MemberID")) {%>selected<%}%>>[mvnforum.common.member.id]</option>
      <option value="MemberName" <%if (sort.equals("MemberName")) {%>selected<%}%>>[mvnforum.common.member.login_name]</option>
      <option value="MemberFirstname" <%if (sort.equals("MemberFirstname")) {%>selected<%}%>>[mvnforum.common.member.first_name]</option>
      <option value="MemberLastname" <%if (sort.equals("MemberLastname")) {%>selected<%}%>>[mvnforum.common.member.last_name]</option>
      <option value="MemberGender" <%if (sort.equals("MemberGender")) {%>selected<%}%>>[mvnforum.common.member.gender]</option>
      <option value="MemberBirthday" <%if (sort.equals("MemberBirthday")) {%>selected<%}%>>[mvnforum.common.member.birthday]</option>
      <option value="MemberCreationDate" <%if (sort.equals("MemberCreationDate")) {%>selected<%}%>>[mvnforum.common.member.join_date]</option>
      <option value="MemberLastLogon" <%if (sort.equals("MemberLastLogon")) {%>selected<%}%>>[mvnforum.common.member.last_login]</option>
      <option value="MemberViewCount" <%if (sort.equals("MemberViewCount")) {%>selected<%}%>>[mvnforum.common.view_count]</option>
      <option value="MemberPostCount" <%if (sort.equals("MemberPostCount")) {%>selected<%}%>>[mvnforum.common.post_count]</option>
      </select>
      [mvnforum.common.order]
      <select name="order">
      <option value="ASC" <%if (order.equals("ASC")) {%>selected<%}%>>[mvnforum.common.ascending]</option>
      <option value="DESC" <%if (order.equals("DESC")) {%>selected<%}%>>[mvnforum.common.descending]</option>
      </select>

      <input type="button" value="[mvnforum.common.go]" onclick="disabled=true; submit();" class="liteoption">
    </form>
    </td>
  </tr>
</table>

<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td nowrap>[mvnforum.common.member.id]</td>
    <td nowrap>[mvnforum.common.member.full_name]</td>
    <td nowrap>[mvnforum.common.member.email]</td>
    <td nowrap align="center">[mvnforum.common.view_count]</td>
    <td nowrap align="center">[mvnforum.common.post_count]</td>
    <td nowrap align="center">[mvnforum.common.member.join_date]</td>
    <td nowrap align="center">[mvnforum.common.member.last_login]</td>
  </tr>


<%
boolean odd = false;
for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
    MemberBean memberBean = (MemberBean)iterator.next();
    odd = !odd;
%>
<pg:item>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td nowrap>
    <%if ( (memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST) ) {%>
      <%-- @todo: replace alt string in next <img> --%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/nogender.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]">
      <%if (memberBean.getMemberStatus() == 1) {%>
      <%} else {%>
      <%}%>
      <span class="memberName"><%=memberBean.getMemberName()%></span>
    <%} else {%>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]">
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="[mvnforum.common.member.female]" title="[mvnforum.common.member.female]">
      <%}%>
      <%if (memberBean.getMemberStatus() == 1) {%>
      <a
      <%} else {%>
      <a class="memberName"
      <%}%>
      href="viewmember?memberid=<%=memberBean.getMemberID()%>"><%=memberBean.getMemberName()%></a>
    <%}%>
    </td>
    <td nowrap>
    <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
    <%} else if (onlineUser.isGuest()) {%>
      [mvnforum.common.member.name.hidden_to_guest]
    <%} else if ( (memberBean.getMemberNameVisible()==1) || (permission.canAdminSystem()) ) {%>
      <%=memberBean.getMemberFirstname()%> <%=memberBean.getMemberLastname()%>
    <%} else { %>
      [mvnforum.common.member.name.dont_want_to_show]
    <%}%>
    </td>
    <td nowrap>
    <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
    <%} else if (onlineUser.isGuest()) {%>
      [mvnforum.common.member.email.hidden_to_guest]
    <%} else if ( (memberBean.getMemberEmailVisible()==1) || (permission.canAdminSystem()) ) {%>
      <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
    <%} else { %>
      [mvnforum.common.member.email.dont_want_to_show]
    <%}%>
    </td>
    <td nowrap align="center"><%=memberBean.getMemberViewCount()%></td>
    <td nowrap align="center"><%=memberBean.getMemberPostCount()%></td>
    <td nowrap align="center">
    <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
    <%} else {%>
      <%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%>
    <%}%>
    </td>
    <td nowrap align="center">
    <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
    <%} else {%>
      <%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%>
    <%}%>
    </td>
  </tr>
</pg:item>
<%
}//for
if (memberBeans.size() == 0) {
%>
  <tr class="trow1"><td colspan="7" align="center"><b>[mvnforum.user.listmembers.table.no_member]</b></td></tr>
<% }//if %>
</table>

<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>
</pg:pager>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
