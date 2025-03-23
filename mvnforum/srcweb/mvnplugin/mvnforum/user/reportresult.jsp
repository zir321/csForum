<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/reportresult.jsp,v 1.4 2004/11/03 14:52:23 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.4 $
 - $Date: 2004/11/03 14:52:23 $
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
                 net.myvietnam.mvncore.exception.AssertionException,
                 net.myvietnam.mvncore.exception.ObjectNotFoundException" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.util.StringUtil" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>

<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.reportresult.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
int forumID = ((Integer)request.getAttribute("forum")).intValue();
String range = "";
if (forumID > 0) {
    int catID = ForumCache.getInstance().getBean(forumID).getCategoryID();
    range = MyUtil.filterCategoryName(CategoryCache.getInstance().getBean(catID),onlineUser) + " / " + ForumCache.getInstance().getBean(forumID).getForumName();
} else if (forumID < 0) {
    range = MyUtil.filterCategoryName(CategoryCache.getInstance().getBean(-forumID),onlineUser);
} else {
    range = "[mvnforum.user.report.all_forums]";
}
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="report">[mvnforum.user.report.title]</a>&nbsp;&raquo;&nbsp;
    <%=range%>&nbsp;&raquo;&nbsp;[mvnforum.user.reportresult.title]
    </td>
  </tr>
</table>
<br/>

<%
int totalReports   = ((Integer)request.getAttribute("TotalReports")).intValue();
int resultPerPage = ((Integer)request.getAttribute("rows")).intValue();
Collection reports = (Collection)request.getAttribute("reports");

%>

<pg:pager
  url="reportprocess"
  items="<%= totalReports %>"
  maxPageItems="<%= resultPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.reports]"; %>
<%-- keep track of preference --%>
<pg:param name="member"/>
<pg:param name="forum"/>
<pg:param name="rows"/>
<pg:param name="fromDate"/>
<pg:param name="toDate"/>

<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.user.reportresult.type]</td>
    <td align="center">[mvnforum.user.reportresult.number]</td>
    <td>[mvnforum.user.reportresult.thread]</td>
    <td align="center">[mvnforum.user.reportresult.member]</td>
    <td align="center">[mvnforum.user.reportresult.time]</td>
    <td align="center">[mvnforum.user.reportresult.priority]</td>
  </tr>
<%
boolean odd = false;
for (Iterator iterator = reports.iterator(); iterator.hasNext(); ) {
    Map report = (Map)iterator.next();
    int threadID = ((Integer) report.get("thread")).intValue();
    odd = !odd;
%>
<pg:item>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td><%=report.get("type")%></td>
    <td align="center"><b><%=((Integer)report.get("number")).intValue()%></b></td>
    <%if (threadID != 0) {
        ThreadBean threadBean = DAOFactory.getThreadDAO().getBean(threadID);
    %>
    <td><a href="viewthread?thread=<%=threadBean.getThreadID()%>" class="messageTopic">
        <%=MyUtil.filter(threadBean.getThreadTopic(), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
      </a><br/>
      <%
        int threadDestID = 0;
        try {
            if (threadBean.getReferenceThreadID() != 0) {
                ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(threadBean.getReferenceThreadID());
                threadDestID = threadBean.getReferenceThreadID();
            }
        } catch(ObjectNotFoundException obje) {
        }
        if (threadDestID != 0) {
      %>
      <a class="searchTopic" href="viewthread?thread=<%=threadDestID %>">[mvnforum.common.reference]</a><BR>
      <%
         }
      %>
      <%=MyUtil.filter(StringUtil.getShorterString(threadBean.getThreadBody()), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
    </td>
    <%} else {%>
    <td > </td>
    <%}%>
    <% if (threadID > 0) {%>
    <td align="center"><a class="messageTopic" href="viewmember?member=<%=report.get("member")%>"><%=report.get("member")%></a></td>
    <%} else {%>
    <td align="center"><b><%=report.get("member")%></b></td>
    <%}%>
    <td align="center"><b><%=report.get("time")%></b></td>
    <td align="center"><b><%=report.get("priority")%></b></td>
  </tr>
</pg:item>
<%
}//for
if (totalReports == 0) {
%>
  <tr class="trow1"><td colspan="6" align="center"><b>[mvnforum.user.reportresult.no_report]</b></td></tr>
<%}%>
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
