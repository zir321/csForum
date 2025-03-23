<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/listforums.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="java.util.*" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.auth.OnlineUserAction" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Alle Foren auflisten</title>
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
    Alle Foren auflisten
    </td>
  </tr>
</table>
<br/>

<%
int numberOfTopics = ((Integer)request.getAttribute("NumberOfThreads")).intValue();
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
MemberBean lastMember = (MemberBean)request.getAttribute("MemberBean");
long numberOfMembers = ((Integer)request.getAttribute("NumberOfMembers")).intValue();

//Copy code from listonlineusers.jsp
Collection onlineUserActions = (Collection)request.getAttribute("OnlineUserActions");
int guestCount = 0;
int memberCount = 0;
int anonymousCount = 0;
for (Iterator countIterator = onlineUserActions.iterator(); countIterator.hasNext(); ) {
    OnlineUserAction onlineUserAction = (OnlineUserAction)countIterator.next();
    int mID = onlineUserAction.getMemberID();
    if ( (mID==0) || (mID==MVNForumConstant.MEMBER_ID_OF_GUEST) ) {
        guestCount++;
    } else {
        memberCount++;
    }
}
%>
<table width="95%" align="center">
  <tr>
    <td class="hightlight"><%=MyUtil.replaceForumName("Alle Foren in csForum:")%> (<%=numberOfPosts%> Beiträge [mvnforum.common.in] <%=numberOfTopics%> Themen)</td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Forum Name/Beschreibung</td>
    <td align="center">Themen</td>
    <td align="center">Beiträge</td>
    <td align="center">Letzter Beitrag</td>
  </tr>
<%
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection categoryBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();
int categoryCount = 0;

for (Iterator catIterator = categoryBeans.iterator(); catIterator.hasNext(); ) {
    CategoryBean categoryBean = (CategoryBean)catIterator.next();
    int forumCountInCurrentCategory = 0;
    for (Iterator forumIterator = forumBeans.iterator(); forumIterator.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIterator.next();
        if ((forumBean.getCategoryID() == categoryBean.getCategoryID()) && permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) {
            forumCountInCurrentCategory++;
            if (forumCountInCurrentCategory == 1)
            {
               categoryCount ++; 
%>
  <tr class="tcat">
    <td colspan="5">
      <b><%=MyUtil.filterCategoryName(categoryBean,onlineUser)%></b><br/>
      <%=MyUtil.filter(categoryBean.getCategoryDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
  </tr>
<%
            }
%>
  <tr class="trow<%=(forumCountInCurrentCategory+1)%2+1%>">
    <td width="16"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=MyUtil.getForumIconName(onlineUser.getLastLogonTimestamp().getTime(), forumBean.getForumLastPostDate().getTime())%>" border="0"></td>
    <td>
      <a href="listthreads?forum=<%=forumBean.getForumID()%>" class="messageTopic"><%=forumBean.getForumName()%></a><br/>
      <%=MyUtil.filter(forumBean.getForumDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
    <td align="center"><b><%=forumBean.getForumThreadCount()%></b></td>
    <td align="center"><b><%=forumBean.getForumPostCount()%></b></td>
    <td align="center" nowrap>
<%if ( (forumBean.getLastPostMemberName().length() == 0) || (forumBean.getForumThreadCount() == 0) ) {%>
    Keine Beiträge
<%} else {%>
    <%=onlineUser.getGMTTimestampFormat(forumBean.getForumLastPostDate())%><br/>
    durch
    <a href="viewmember?member=<%=forumBean.getLastPostMemberName()%>" class="memberName"><%=forumBean.getLastPostMemberName()%></a>
<%} // else %>
    </td>
  </tr>
<%
        }//if the forum is in the current category
    } //for forumIndex
    //if (forumCountInCurrentCategory == 0) {
%>
<!--
  <tr class="trow1">
    <td colspan="5" align="center"><b>In dieser Kategorie gibt es noch kein Forum</b></td>
  </tr>
-->
<%
    //}// if no forum in this category
} //for catIndex
%>
<%
if (categoryCount == 0) {
%>
  <tr class="trow1">
    <td colspan="5" align="center"><b>Es gibt noch keine Kategorie</b></td>
  </tr>
<%
}// if no category
%>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Allgemeine Informationen</td>
  </tr>
  <tr class="trow1">
    <td width="30" class="trow1"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/user.gif"></td>
    <td>
      <table width="100%" cellspacing="1" cellpadding="3" align="center">
        <tr class="trow2">
          <td width="100%">
            Gesamtzahl Kategorien: <b><%=categoryBeans.size()%></b><br/>
            Gesamtzahl Foren: <b><%=forumBeans.size()%></b><br/>
          </td>
        </tr>
        <tr class="trow2">
          <td width="100%">
            Gesamtzahl Themen: <b><%=numberOfTopics%></b><br/>
            Gesamtzahl Beiträge: <b><%=numberOfPosts%></b><br/>
            Gesamtzahl Mitglieder: <b><%=numberOfMembers%></b><br/>
            Neuestes Mitglied: <a href="viewmember?memberid=<%=lastMember.getMemberID()%>" class="memberName"><%=lastMember.getMemberName()%></a>
          </td>
        </tr>
        <tr class="trow2">
          <td>
            Es gibt <b><%=onlineUserActions.size()%></b> Online Benutzer 
            (<b><%=guestCount%></b> <%=(guestCount>1) ?"Gäste":"[mvnforum.common.guest]"%>, 
            <b><%=memberCount%></b> <%=(memberCount>1)?"Mitglieder":"Mitglied"%>) <br/>
            Online Benutzer:
              <%
                for (Iterator iterator = onlineUserActions.iterator(); iterator.hasNext(); ) {
                  OnlineUserAction onlineUserAction = (OnlineUserAction)iterator.next();
                  int mID = onlineUserAction.getMemberID();
                  String mName = onlineUserAction.getMemberName();
                  if ( (mID!=0) && (mID!=MVNForumConstant.MEMBER_ID_OF_GUEST) ) { %>
                <a href="viewmember?memberid=<%=mID%>" class="memberName"><%=mName%></a>&nbsp;
                <%} /*if (!guest)*/%>
              <%} /*for*/%>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
