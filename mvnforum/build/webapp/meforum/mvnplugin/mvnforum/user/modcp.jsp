<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/modcp.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
 - @author: Igor Manic   imanic@users.sourceforge.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="java.util.*" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Steuerzentrale Moderation</title>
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Steuerzentrale Moderation
    </td>
  </tr>
</table>
<br/>

<%
CategoryCache categoryCache = CategoryCache.getInstance();
Collection categoryBeans = categoryCache.getBeans();
Collection forumBeans = (Collection)request.getAttribute("ForumBeans");
int pendingThreadCount = ((Integer)request.getAttribute("PendingThreadCount")).intValue();
int threadsWithPendingPostsCount = ((Integer)request.getAttribute("ThreadsWithPendingPostsCount")).intValue();
%>
<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="pagedesc">
    <td valign="top">
      <%=MyUtil.replaceForumName("Dies ist die Steuerzentrale für alle Moderationsaufgaben. Für die Moderation des csForum haben Sie die Möglichkeit, aktuell anstehende Themen und Themen mit anstehenden Beiträgen anzusehen. Um Themen und Beiträge in einem spezifischen Forum zu moderieren verwenden Sie bitte nachfolgende Tabelle. Um Themen und Beiträge in allen Foren zu moderieren klicken Sie bitte auf einen der nächsten beiden Links.")%>
      <br/>
      <a class="command" href="listrecentpendingthreads">Anstehende Themen</a>
      <%if (pendingThreadCount > 0) {%><span class="pendingyes">(<%=pendingThreadCount%>)</span><%}%>
      <br>
      <a class="command" href="listrecentthreadswithpendingposts">Themen mit anstehenden Beiträgen</a>
      <%if (threadsWithPendingPostsCount > 0) {%><span class="pendingyes">(<%=threadsWithPendingPostsCount%>)</span><%}%>
      <br>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Forum Name/Beschreibung</td>
    <td align="center">Anstehende Themen</td>
    <td align="center">Themen mit anstehenden Beiträgen</td>
    <td align="center">Anstehende Beiträge</td>
  </tr>
<%
for (Iterator catIterator = categoryBeans.iterator(); catIterator.hasNext(); ) {
    CategoryBean categoryBean = (CategoryBean)catIterator.next();
%>
  <tr class="tcat">
    <td colspan="4">
      <b><%=MyUtil.filterCategoryName(categoryBean,onlineUser)%></b><br/>
      <%=MyUtil.filter(categoryBean.getCategoryDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
  </tr>
<%
    int forumCountInCurrentCategory = 0;
    for (Iterator forumIterator = forumBeans.iterator(); forumIterator.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIterator.next();
        int forumID = forumBean.getForumID();
        if ((forumBean.getCategoryID() == categoryBean.getCategoryID()) && permission.canModerateThread(forumID) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) {
            forumCountInCurrentCategory++;
%>
  <tr class="trow<%=(forumCountInCurrentCategory+1)%2+1%>">
    <td>
      <a href="listthreads?forum=<%=forumID%>" class="messageTopic"><%=forumBean.getForumName()%></a><br/>
      <%=MyUtil.filter(forumBean.getForumDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
    <td align="center" class="<%=forumBean.getPendingThreadCount()>0? "pendingyes" : "pendingno"%>">
      <%=forumBean.getPendingThreadCount()%>
      <%if (forumBean.getPendingThreadCount()>0) {%>
        <br/><a class="command" href="moderatependingthreads?forum=<%=forumID%>">Anstehende Themen</a>
      <%}%>
    </td>
    <td align="center" class="<%=forumBean.getThreadsWithPendingPostsCount()>0? "pendingyes" : "pendingno"%>">
      <%=forumBean.getThreadsWithPendingPostsCount()%>
      <%if (forumBean.getThreadsWithPendingPostsCount()>0) {%>
        <br/><a class="command" href="listthreadswithpendingposts?forum=<%=forumID%>">Themen mit anstehenden Beiträgen</a>
      <%}%>
    </td>
    <td align="center" class="<%=forumBean.getPendingPostCount()>0? "pendingyes" : "pendingno"%>">
      <%=forumBean.getPendingPostCount()%>
    </td>
  </tr>
<%
        }//if the forum is in the current category
    } //for forumIndex
    if (forumCountInCurrentCategory == 0) {
%>
  <tr class="trow1">
    <td colspan="4" align="center"><b>In dieser Kategorie gibt es noch kein Forum</b></td>
  </tr>
<%
    }// if no forum in this category
} //for catIndex
%>
<%
if (categoryBeans.size() == 0) {
%>
  <tr class="trow1">
    <td colspan="4" align="center"><b>Es gibt noch keine Kategorie</b></td>
  </tr>
<%
}// if no category
%>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
