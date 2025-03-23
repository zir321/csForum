<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/listthreads.jsp,v 1.4 2004/10/25 13:28:10 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.4 $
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
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.util.StringUtil" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>

<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>

<%! 
String getThreadStatusName(int threadStatus) {
  String result = null;
  switch (threadStatus) {
    case ThreadBean.THREAD_STATUS_DEFAULT:
      result = "[mvnforum.common.thread.status.normal]";
      break;
    case ThreadBean.THREAD_STATUS_DISABLED:
      result = "[mvnforum.common.thread.status.disabled]";
      break;
    case ThreadBean.THREAD_STATUS_LOCKED:
      result = "[mvnforum.common.thread.status.locked]";
      break;
    case ThreadBean.THREAD_STATUS_CLOSED:
      result = "[mvnforum.common.thread.status.closed]";
      break;
    case ThreadBean.THREAD_STATUS_ACCEPTED:
      result = "[mvnforum.common.thread.status.accepted]";
      break;
    case ThreadBean.THREAD_STATUS_DELETE:
      result = "[mvnforum.common.thread.status.delete]";
      break;
    default:
      //throw new AssertionException("Cannot find matching thread status.");
  }
  return result;
}

String getForumStatusName(int forumStatus) {
  String result = null;
  switch (forumStatus) {
    case ForumBean.FORUM_STATUS_DEFAULT:
      result = "[mvnforum.common.forum.status.normal]";
      break;
    case ForumBean.FORUM_STATUS_DISABLED:
      result = "[mvnforum.common.forum.status.disabled]";
      break;
    case ForumBean.FORUM_STATUS_LOCKED:
      result = "[mvnforum.common.forum.status.locked]";
      break;
    case ForumBean.FORUM_STATUS_CLOSED:
      result = "[mvnforum.common.forum.status.closed]";
      break; 
    default:
      //throw new AssertionException("Cannot find matching forum status.");
  }
  return result;
}
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.listthreads.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/mvnnav.js"></script>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/swfobject.js"></script>
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/jquery.js"></script>
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/amazingaudioplayer.js"></script>
<link rel="stylesheet" type="text/css" href="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-1.css">
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-1.js"></script>
<link rel="stylesheet" type="text/css" href="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-2.css">
<script src="<%=contextPath%>/mvnplugin/mvnforum/AAP/audioplayerengine/initaudioplayer-2.js"></script>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
int forumID         = ParamUtil.getParameterInt(request, "forum");
int totalThreads    = ((Integer)request.getAttribute("TotalThreads")).intValue();
int totalPosts      = ((Integer)request.getAttribute("TotalPosts")).intValue();
int pendingThreadCount = ((Integer)request.getAttribute("PendingThreadCount")).intValue();
int threadsWithPendingPostsCount = ((Integer)request.getAttribute("ThreadsWithPendingPostsCount")).intValue();
Collection threadBeans = (Collection) request.getAttribute("ThreadBeans");
Collection titleThreads = (Collection)request.getAttribute("TitleThreads");
Collection listThreads = (Collection)request.getAttribute("ListThreads");
int memberPostsPerPage = onlineUser.getPostsPerPage();

CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();
ForumBean currentForumBean = forumCache.getBean(forumID);
CategoryBean curremtCategoryBean = categoryCache.getBean(currentForumBean.getCategoryID());
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <%if (onlineUser.isMember()) {%>
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a>&nbsp;&raquo;&nbsp;
    <%}%>
   [mvnforum.common.forum]: <%=MyUtil.filterCategoryName(curremtCategoryBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(currentForumBean,onlineUser)%>
    </td>
  </tr>
</table>
<br/>

<%if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr class="messageText"><td>
    <form>
[mvnforum.common.quick_go] &raquo; <select name="FastGoForum" onChange="gotoPage(this.options[this.selectedIndex].value)">
<%
for (Iterator catIter = catBeans.iterator(); catIter.hasNext(); ) {
    CategoryBean catBean = (CategoryBean)catIter.next();
    int catID = catBean.getCategoryID();
    int forumsInCurrentCat = forumCache.getNumberOfBeans(catID);
    if (forumsInCurrentCat == 0) continue; %>
    <%
    int cnt = 0;
    for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIter.next();
        if (forumBean.getCategoryID() != catID) continue;
        if (permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) { 
            cnt ++;
            if (cnt == 1){%>
        <option value=""></option>
        <option value="listforums"><%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%></option>
        <option value="">---------------------------------</option>
            <%}%>
        <option value="listthreads?forum=<%=forumBean.getForumID()%>" <%if (forumBean.getForumID() == forumID) {%>selected<%}%>>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
<%      } //if
    } // for forum
}// for category %>
      </select>
    </form>
  </td></tr>
</table>
<%}%>

<%
String sort  = ParamUtil.getParameter(request, "sort");
String order = ParamUtil.getParameter(request, "order");
if (sort.length() == 0) sort = "ThreadLastPostDate";
if (order.length() == 0) order = "DESC";
%>
<%if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr>
    <td nowrap class="messageText">
    <form action="listthreads">
      <input type="hidden" name="forum" value="<%=forumID%>">
      [mvnforum.common.sort_by]
      <select name="sort">
      <option value="ThreadTopic" <%if (sort.equals("ThreadTopic")) {%>selected<%}%>>[mvnforum.common.post.topic]</option>
      <option value="ThreadLastPostDate" <%if (sort.equals("ThreadLastPostDate")) {%>selected<%}%>>[mvnforum.common.post.last_post_date]</option>
      <option value="ThreadCreationDate" <%if (sort.equals("ThreadCreationDate")) {%>selected<%}%>>[mvnforum.common.post.first_post_date]</option>
      <option value="ThreadID" <%if (sort.equals("ThreadID")) {%>selected<%}%>>[mvnforum.common.post.id]</option>
      <option value="MemberName" <%if (sort.equals("MemberName")) {%>selected<%}%>>[mvnforum.common.post.author]</option>
      <option value="ThreadReplyCount" <%if (sort.equals("ThreadReplyCount")) {%>selected<%}%>>[mvnforum.common.reply_count]</option>
      <option value="ThreadViewCount" <%if (sort.equals("ThreadViewCount")) {%>selected<%}%>>[mvnforum.common.view_count]</option>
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
<%}%>

<pg:pager
  url="listthreads"
  items="<%= totalThreads %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.threads]"; %>
<%-- keep track of preference --%>
<pg:param name="sort"/>
<pg:param name="order"/>
<pg:param name="forum"/>

<%if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr>
    <td valign="bottom" class="hightlight">
      <%if(currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_DEFAULT) {%>
      <span class="messageText">[mvnforum.common.forum.status]: <span class="warning"><%=getForumStatusName(currentForumBean.getForumStatus())%></span></span><br/>
      <% } %>
      [mvnforum.user.listthreads.table.desc] (<%=totalPosts%> [mvnforum.common.posts] [mvnforum.common.in] <%=totalThreads%> [mvnforum.common.threads])
      <%if (MVNForumConfig.getEnableRSS() && permission.canAdminSystem()) {%>
      <a href="rss?forum=<%=forumID%>"><img src="<%=request.getContextPath()%>/mvnplugin/mvnforum/images/icon/xml.gif" alt="[mvnforum.common.forum_rss]" title="[mvnforum.common.forum_rss]" border="0" align="bottom"></a>
      <% } %>
    </td>
    <td align="right" valign="bottom">
      <% if (permission.canModerateThread(forumID)) { %>
        <% if (threadsWithPendingPostsCount > 0) { %>
        <a class="command" href="listthreadswithpendingposts?forum=<%=forumID%>">
        &#91;[mvnforum.user.modcp.threads_has_pending_posts] <span class="pendingyes">(<%=threadsWithPendingPostsCount%>)</span>]
        </a>&nbsp;
        <% } %>
        <% if (pendingThreadCount > 0) { %>
        <a class="command" href="moderatependingthreads?forum=<%=forumID%>">
        &#91;[mvnforum.user.modcp.pending_threads] <span class="pendingyes">(<%=pendingThreadCount%>)</span>]
        </a><br/>
        <% } %>
      <% }//if can moderate thread%>
      <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddThread(forumID)) && (currentForumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) ) { %>
      <a class="command" href="addpost?forum=<%=forumID%>">[mvnforum.user.listthreads.new_thread]</a>
      <% }//if can new post%>
    </td>
  </tr>
</table>
<%}%>

<%if (onlineUser.isMember()) {%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="3">[mvnforum.common.thread]</td>
    <td align="center">[mvnforum.common.thread_status]</td>
    <td align="center">[mvnforum.common.post.author]</td>
    <td align="center">[mvnforum.common.reply_count]</td>
    <td align="center">[mvnforum.common.view_count]</td>
    <td align="center">[mvnforum.common.last_post]</td>
  </tr>

<%
boolean odd = false;
for (Iterator iterator = threadBeans.iterator(); iterator.hasNext(); ) {
    ThreadBean threadBean = (ThreadBean)iterator.next();
    PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
    odd = !odd;
%>
<pg:item>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td width="16"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=MyUtil.getThreadIconName(onlineUser.getLastLogonTimestamp().getTime(), threadBean.getThreadLastPostDate().getTime(), threadBean.getThreadReplyCount()+1)%>" border="0"></td>
    <td width="16"><b><%=threadBean.getThreadID()%></b></td>
    <%--<td width="16"><%=EnableEmotionFilter.filter(threadBean.getThreadIcon(), ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR)%></td>--%>
    <td>
      <a href="viewthread?thread=<%=threadBean.getThreadID()%>" class="messageTopic">
        <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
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
    <td align="center"><b><%=getThreadStatusName(threadBean.getThreadStatus())%></b></td>
    <td align="center">
      <% if ((threadBean.getMemberName()!=null) && (threadBean.getMemberName().length()>0)) { %>
      <a href="viewmember?member=<%=threadBean.getMemberName()%>" class="memberName"><%=threadBean.getMemberName()%></a>
      <% } %>
    </td>
    <td align="center"><b><%=threadBean.getThreadReplyCount()%></b></td>
    <td align="center"><b><%=threadBean.getThreadViewCount()%></b></td>
    <td align="center">
      <%=onlineUser.getGMTTimestampFormat(threadBean.getThreadLastPostDate())%><br/>
      <% if ((threadBean.getLastPostMemberName()!=null) && (threadBean.getLastPostMemberName().length()>0)) { %>
      [mvnforum.common.by] <a href="viewmember?member=<%=threadBean.getLastPostMemberName()%>" class="memberName"><%=threadBean.getLastPostMemberName()%></a>&nbsp;
      <% } %>
      <a href="viewthread?thread=<%=threadBean.getThreadID()%>&lastpage=yes#lastpost" class="messageTopic"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/right.gif" border="0" alt="[mvnforum.common.last]" title="[mvnforum.common.last]"></a>
    </td>
  </tr>
</pg:item>
<%

}//for
if (threadBeans.size() == 0) { %>
  <tr class="trow1"><td colspan="8" align="center"><b>[mvnforum.user.listthreads.table.no_thread]</b></td></tr>
<% }//if %>
</table>
<%} else {%>

<table align="center" border="0" cellpadding="0" cellspacing="0" width="95%">
  <!-- Left section -->
  <td width="20%" valign="top">
    <%@ include file="navigation.jsp"%>
  </td>
  <!-- End of left section -->
  <td style="width: 5px;">&nbsp;&nbsp;</td>
  <!-- Center section -->
  <td width="80%" valign="top">

  <%
  int i= 0;
  for (Iterator threadIterator = titleThreads.iterator(); threadIterator.hasNext(); ) {
    ThreadBean threadBean = (ThreadBean)threadIterator.next();
    ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
    PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    if (catBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
    if (permission.canReadPost(threadBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
        i++;
        if (i==1) {
      %>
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
            [mvnforum.common.forum]: <%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%>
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
i=0;
    for (Iterator threadIterator = listThreads.iterator(); threadIterator.hasNext(); ) {
      ThreadBean threadBean = (ThreadBean)threadIterator.next();
      ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
      PostBean postBeanFirst = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
      CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
      if (catBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
      if (permission.canReadPost(threadBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
      i++;
%>

    <% if (i==1) {%>
    <% if (j==0) {%>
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
          [mvnforum.common.forum]: <%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%>
        </td>
      </tr>
      <tr>
        <td class="trow1">
       <%=MyUtil.filter(threadBean.getThreadBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBeanFirst.getPostID(),categoryParentID)%>
      </td></tr>
     </table>
    <br/>
<% }
} if (i>0) {%></td><%}%>
<%}%>



<%
for (int j=0; j<2; j++) {
i=0;
for (Iterator iterator = threadBeans.iterator(); iterator.hasNext(); ) {
    ThreadBean threadBean = (ThreadBean)iterator.next();
    PostBean postBean = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
    ForumBean forumBean = forumCache.getBean(threadBean.getForumID());
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    if (permission.canReadPost(threadBean.getForumID()) && (!onlineUser.isGuest() || threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_CLOSED)) {
        i++;
 %>

      <% if (i==1) {%>
      <% if (j==0) {%>
      <table class="tborder" border="0" cellpadding="0" cellspacing="0" width="100%">
      <%} else {%>
      <td class="body" style="width: 2px;">&nbsp;&nbsp;</td>
      <%}%>

      <td width="50%" valign="top" class="body">
      <%}%>
      <%if (i%2 == j) continue;%>

      <table class="tborder" border="0" cellpadding="1" cellspacing="0" width="100%">
        <tr>
          <td class="<%=MyUtil.getTopicClass(catBean)%>"><a href="viewthread?thread=<%=threadBean.getThreadID()%>&categoryParentID=<%=categoryParentID%>" class="<%=MyUtil.getTopicClass(catBean)%>"><%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></a></td>
        </tr>
      </table>
      <table class="tborder" border="0" cellpadding="2" cellspacing="1" width="100%">
        <tr>
          <td class="trow2">
            [mvnforum.common.forum]: <%=MyUtil.filterCategoryName(catBean,onlineUser,categoryParentID)%> / <%=MyUtil.filterForumName(forumBean,onlineUser)%>
          </td>
        </tr>
        <tr>
          <td class="trow1">
         <%=MyUtil.filter(threadBean.getThreadBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID(),categoryParentID)%>
        </td></tr>
       </table>
      <br/>
  <% }
  } %></td>
  <%}%>
  </table>
    </td>
</table>
<%}%>

<%if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
    <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddThread(forumID)) && (currentForumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) ) { %>
    <td align="right"><a class="command" href="addpost?forum=<%=forumID%>">[mvnforum.user.listthreads.new_thread]</a></td>
    <% }//if can new post%>
  </tr>
</table>
<%}%>
</pg:pager>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
