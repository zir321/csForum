<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/index.jsp,v 1.3 2004/10/25 13:28:10 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.3 $
 - $Date: 2004/10/25 13:28:10 $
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
                 net.myvietnam.mvncore.exception.ObjectNotFoundException" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.auth.OnlineUserAction" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>

<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.util.DateUtil" %>
<%@ page import="net.myvietnam.mvncore.util.StringUtil" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/swfobject.js"></script>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - <%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%></title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/jquery.js"></script>
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/amazingaudioplayer.js"></script>
<link rel="stylesheet" type="text/css" href="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-1.css">
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-1.js"></script>
<link rel="stylesheet" type="text/css" href="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-2.css">
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-2.js"></script>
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
    <%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%>
    </td>
  </tr>
</table>
<br/>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
int numberOfTopics = ((Integer)request.getAttribute("NumberOfThreads")).intValue();
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
Collection coLastPosts = (Collection)request.getAttribute("LastPosts");
Collection coTitleThreads = (Collection)request.getAttribute("TitleThreads");
Collection coListThreads = (Collection)request.getAttribute("ListThreads");

CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection categoryBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();
int forumID = 0;

%>
<table align="center" border="0" cellpadding="0" cellspacing="0" width="95%">
  <!-- Left section -->
  <td width="20%" valign="top">
      <%@ include file="navigation.jsp"%>
      <%if (onlineUser.isMember()) {%>
      <table class="tborder" border="0" cellspacing="1" cellpadding="4" width="100%">
        <tr>
          <td align="center" class="theader">[mvnforum.user.header.welcome] <font color="#FF0000"><%=memberName%></font></td>
        </tr>
        <tr>
          <td class="trow1">
            [mvnforum.user.index.current_time]: <%=onlineUser.getGMTTimestampFormat(DateUtil.getCurrentGMTTimestamp())%><br>
            <a href="logout" class="command">[mvnforum.user.header.logout]</a>
          </td>
        </tr>
      </table>
      <% } %>
<%
if (onlineUser.isMember()) {
//Copy code from listonlineusers.jsp
Collection onlineUserActions = (Collection)request.getAttribute("OnlineUserActions");
MemberBean lastMember = (MemberBean)request.getAttribute("MemberBean");
long numberOfMembers = ((Integer)request.getAttribute("NumberOfMembers")).intValue();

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
} %>
      <br/>
      <table class="tborder" border="0" cellspacing="1" cellpadding="4" width="100%">
        <tr>
          <td align="center" class="theader">[mvnforum.user.header.who_online]</td>
        </tr>
        <tr>
          <td class="trow1">
            [mvnforum.common.there_are] <b><%=onlineUserActions.size()%></b> [mvnforum.common.online_users]
            (<b><%=guestCount%></b> <%=(guestCount>1) ?"[mvnforum.common.guests]":"[mvnforum.common.guest]"%>, 
            <b><%=memberCount%></b> <%=(memberCount>1)?"[mvnforum.common.members]":"[mvnforum.common.member]"%>) <br/>

            [mvnforum.user.header.who_online]:
            <%
              for (Iterator iterator = onlineUserActions.iterator(); iterator.hasNext(); ) {
                OnlineUserAction onlineUserAction = (OnlineUserAction)iterator.next();
                int mID = onlineUserAction.getMemberID();
                String mName = onlineUserAction.getMemberName();
                if ( (mID!=0) && (mID!=MVNForumConstant.MEMBER_ID_OF_GUEST) ) { %>
              <a href="viewmember?memberid=<%=mID%>" class="memberName"><%=mName%></a>&nbsp;
              <%} /*if (!guest)*/%>
            <%} /*for*/%>
            <br/>
            <a href="listonlineusers" class="command">[mvnforum.user.listonlineusers.table.what_are_doing]</a>
          </td>
        </tr>
      </table>
      <br/>
      <table class="tborder" border="0" cellspacing="1" cellpadding="4" width="100%">
        <tr>
          <td align="center" class="theader">[mvnforum.common.statistic]</td>
        </tr>
        <tr>
          <td class="trow1">
            [mvnforum.common.totalcategories]: <b><%=categoryBeans.size()%></b><br/>
            [mvnforum.common.totalforum]: <b><%=forumBeans.size()%></b><br/>
            [mvnforum.common.totaltopic]: <b><%=numberOfTopics%></b><br/>
            [mvnforum.common.totalpost]: <b><%=numberOfPosts%></b><br/>
            [mvnforum.common.totalmember]: <b><%=numberOfMembers%></b><br/>
            [mvnforum.common.latestmember]: <a href="viewmember?memberid=<%=lastMember.getMemberID()%>" class="memberName"><%=lastMember.getMemberName()%></a><br/>
            <%-- Thread nhieu nguoi doc nhat: www: 15000 --%>
          </td>
        </tr>
      </table>

      <br/>
      <%}%>

    </td>
    <!-- End of left section -->
    <td style="width: 5px;">&nbsp;&nbsp;</td>
    <!-- Center section -->
<%--if (onlineUser.isMember()) { --%>
<%
Collection threadBeans = MyUtil.getMemberLOP(memberName);
int i = 0;
%>
    <td width="80%" valign="top">
<%if (onlineUser.isMember()) {%>
    <%if (threadBeans.size() > 0) {%>
      <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">

        <tr>
          <td class="theader">[mvnforum.user.index.open_post_in_each_forum]</td>
        </tr>
      </table>
<%
  for (Iterator iterator = threadBeans.iterator(); iterator.hasNext(); ) {
      ThreadBean threadBean = (ThreadBean)iterator.next();
      PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
      String formFields = postBean.getFormFields();
      ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
      CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
      if (permission.canReadPost(postBean.getForumID())) {
        i++;
      %>
      <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
        <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.forum]: <a href="listthreads?forum=<%=threadBean.getForumID()%>"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%></a> &raquo;
            [mvnforum.common.thread]: <a href="viewthread?thread=<%=threadBean.getThreadID()%>"><%=MyUtil.filterTopic(postBean,onlineUser)%></a>
          </td>
        </tr>
        <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.post.post_by] <a href="viewmember?memberid=<%=postBean.getMemberID()%>" class="memberName"><%=postBean.getMemberName()%></a>
            [mvnforum.common.at] <%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%>
          </td>
        </tr>
        <tr>
          <td class="trow<%=(i%2)+1%>">
            <%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %> � <%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %>
          </td>
        </tr>

        <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.reply_count]: <%=threadBean.getThreadReplyCount()%> ::
            <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddPost(forumBean.getForumID())) && (threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_DEFAULT) && (forumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) ) { %>
            <a href="addpost?parent=<%=postBean.getPostID()%>" class="command">[mvnforum.user.viewthread.link.reply_post]</a>
            <% }//if can new post%>
          </td>
        </tr>
      </table>
      <br/>
   <% }
  }}%>
<%}%>

<%if (onlineUser.isMember()) {%>
<%
  i = 0;

  for (Iterator postIterator = coLastPosts.iterator(); postIterator.hasNext(); ) {
    List infoList = (List)postIterator.next();
    PostBean postBean = (PostBean)infoList.get(0);
    PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(postBean.getThreadID());
    ThreadBean threadBean = (ThreadBean)infoList.get(1);
    ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    if (permission.canReadPost(postBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
        i++;
        if (i==1) {
      %>
     <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
        <tr>
          <td class="theader">[mvnforum.user.index.last_post_in_each_forum]</td>
        </tr>
      </table>
      <%}%>

      <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
        <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.forum]: <a href="listthreads?forum=<%=threadBean.getForumID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%></a> &raquo;
            [mvnforum.common.thread]: <a href="viewthread?thread=<%=threadBean.getThreadID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filter(MyUtil.filterTopic(postBeanFirst,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></a>
          </td>
        </tr>
        <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.post.post_by] <a href="viewmember?memberid=<%=postBean.getMemberID()%>" class="memberName"><%=postBean.getMemberName()%></a>
            [mvnforum.common.at] <%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%>
          </td>
        </tr>
       <tr>
          <td class="trow<%=(i%2)+1%>">
            [mvnforum.common.reply_count]: <%=threadBean.getThreadReplyCount()%>
            <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddPost(forumBean.getForumID())) && (threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_DEFAULT) && (forumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) ) { %> ::
            <a href="addpost?parent=<%=postBean.getPostID()%>" class="command">[mvnforum.user.viewthread.link.reply_post]</a>
            <% }//if can new post%>
          </td>
        </tr>
      </table>
      <br/>
   <% } %>
  <%}}%>

<%if (!onlineUser.isMember()) {%>
<%

  i= 0;
  for (Iterator threadIterator = coTitleThreads.iterator(); threadIterator.hasNext(); ) {
    ThreadBean threadBean = (ThreadBean)threadIterator.next();
    ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
    PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    if (catBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
    if (permission.canReadPost(threadBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
        i++;
        if (i==1) {
      %>
      <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
        <tr>
          <td class="theader">[mvnforum.user.index.title_threads]</td>
        </tr>
      </table>
      <table class="tborder" border="0" cellpadding="0" cellspacing="0" width="100%">

      <td colspan=2 width="100%" valign="top" class="body">
      <%}%>

      <table class="tborder" border="0" cellpadding="1" cellspacing="0" width="100%">
        <tr>
          <td class="<%=MyUtil.getTopicClass(catBean)%>"><a href="viewthread?thread=<%=threadBean.getThreadID()%>&categoryParentID=<%=categoryParentID%>" class="<%=MyUtil.getTopicClass(catBean)%>"><%=MyUtil.filter(MyUtil.filterTopic(postBeanFirst,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></a></td>
        </tr>
      </table>
      <table class="tborder" border="0" cellpadding="2" cellspacing="1" width="100%">
        <tr>
          <td class="trow2">
            [mvnforum.common.forum]: <a href="listthreads?forum=<%=threadBean.getForumID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%></a>
          </td>
        </tr>
        <tr>
          <td class="trow1">
         <%=MyUtil.filter(postBeanFirst.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBeanFirst.getPostID(),categoryParentID)%>
        </td></tr>
      </table>
      <br/>
   <% }
  } if (i>0) {%></td><%}%>

    <%

    for (int j=0; j<2; j++) {
    i = 0;

      for (Iterator threadIterator = coListThreads.iterator(); threadIterator.hasNext(); ) {
        ThreadBean threadBean = (ThreadBean)threadIterator.next();
        ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
        PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
        CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
        if (catBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
        if (permission.canReadPost(threadBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
          i++;
          if (i==1) {
        %>
        <% if (j==0) {%>
        <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
          <tr>
            <td class="theader">[mvnforum.user.index.list_threads]</td>
          </tr>
        </table>
        <table class="tborder" border="0" cellpadding="0" cellspacing="0" width="100%">
        <%} else {%>
        <td class="body" style="width: 2px;">&nbsp;&nbsp;</td>
        <%}%>

        <td width="50%" valign="top" class="body">
        <%}%>
        <%if (i%2 == j) continue;%>

        <table class="tborder" border="0" cellpadding="1" cellspacing="0" width="100%">
          <tr>
            <td class="<%=MyUtil.getTopicClass(catBean)%>"><a href="viewthread?thread=<%=threadBean.getThreadID()%>&categoryParentID=<%=categoryParentID%>" class="<%=MyUtil.getTopicClass(catBean)%>"><%=MyUtil.filter(MyUtil.filterTopic(postBeanFirst,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></a></td>
          </tr>
        </table>
        <table class="tborder" border="0" cellpadding="2" cellspacing="1" width="100%">
          <tr>
            <td class="trow2">
              [mvnforum.common.forum]: <a href="listthreads?forum=<%=threadBean.getForumID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%></a>
            </td>
          </tr>
          <tr>
            <td class="trow1">
           <%=MyUtil.filter(postBeanFirst.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBeanFirst.getPostID(),categoryParentID)%>
          </td></tr>
        </table>
        <br/>
     <% }
    } if (i>0) {%></td><%}%>
    <%}%>
<%

  for (int j=0; j<2; j++) {
  i = 0;

  for (Iterator postIterator = coLastPosts.iterator(); postIterator.hasNext(); ) {
    List infoList = (List)postIterator.next();
    PostBean postBean = (PostBean)infoList.get(0);
    PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(postBean.getThreadID());
    ThreadBean threadBean = (ThreadBean)infoList.get(1);
    ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    if (catBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
    if (permission.canReadPost(postBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
        i++;
        if (i==1) {
      %>
      <% if (j==0) {%>
      <table class="tborder" border="0" cellpadding="4" cellspacing="1" width="100%">
        <tr>
          <td class="theader">[mvnforum.user.index.last_post_in_each_forum]</td>
        </tr>
      </table>
      <table class="tborder" border="0" cellpadding="0" cellspacing="0" width="100%">
      <%} else {%>
      <td class="body" style="width: 2px;">&nbsp;&nbsp;</td>
      <%}%>

      <td width="50%" valign="top" class="body">
      <%}%>
      <%if (i%2 == j) continue;%>

      <table class="tborder" border="0" cellpadding="1" cellspacing="0" width="100%">
        <tr>
          <td class="<%=MyUtil.getTopicClass(catBean)%>"><a href="viewthread?thread=<%=threadBean.getThreadID()%>&categoryParentID=<%=categoryParentID%>" class="<%=MyUtil.getTopicClass(catBean)%>"><%=MyUtil.filter(MyUtil.filterTopic(postBeanFirst,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></a></td>
        </tr>
      </table>
      <table class="tborder" border="0" cellpadding="2" cellspacing="1" width="100%">
        <tr>
          <td class="trow2">
            [mvnforum.common.forum]: <a href="listthreads?forum=<%=threadBean.getForumID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%></a>
          </td>
        </tr>
        <tr>
          <td class="trow1">
         <%=MyUtil.filter(postBeanFirst.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBeanFirst.getPostID(),categoryParentID)%>
        </td></tr>
      </table>
      <br/>
   <% }
  } %></td>
  <%}%>
  </table>
  <%}%>
    </td>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
