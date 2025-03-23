<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/viewthread.jsp,v 1.12 2004/11/10 12:38:08 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.12 $
 - $Date: 2004/11/10 12:38:08 $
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
<%@ page import="java.util.*,
                 net.myvietnam.mvncore.db.DBUtils,
                 net.myvietnam.mvncore.exception.ObjectNotFoundException,
                 java.sql.SQLException,
                 net.myvietnam.mvncore.exception.DatabaseException" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.exception.AssertionException" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>
<%@ page import="com.mvnforum.MyUtil" %>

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
<%
ThreadBean threadBean  = (ThreadBean)request.getAttribute("ThreadBean");
PostBean postBean1 = DAOFactory.getPostDAO().getFirstPost_inThread(threadBean.getThreadID());
Collection postBeans = (Collection)request.getAttribute("PostBeans");
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
int previousTopic = ((Integer)request.getAttribute("PreviousTopic")).intValue();
int nextTopic     = ((Integer)request.getAttribute("NextTopic")).intValue();
int pendingPostCount   = ((Integer)request.getAttribute("PendingPostCount")).intValue();
int memberPostsPerPage = onlineUser.getPostsPerPage();
%>

<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.viewthread.title] - <%=MyUtil.filterTopic(postBean1,onlineUser)%></title>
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
<script type="text/javascript">
function VoteForm() {
  document.voteform.votebutton.disabled=true;
  document.voteform.submit();
}
</script>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>
<pg:pager
  url="viewthread"
  items="<%= numberOfPosts %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.posts]"; %>
<%-- keep track of preference --%>
<pg:param name="thread"/>

<%
// current offset, use to remember offset state after we update any post
//int offset = 0;
try {
    //offset = ((Integer)request.getAttribute("offset")).intValue();
    offset = new Integer((String)request.getAttribute("offset"));
} catch (Exception e) {
    // do nothing
}

CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection categoryBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();

int forumID = threadBean.getForumID();
ForumBean currentForumBean = forumCache.getBean(forumID);
String forumName = currentForumBean.getForumName();

CategoryBean curremtCategoryBean = categoryCache.getBean(currentForumBean.getCategoryID());

int threadID = ParamUtil.getParameterInt(request, "thread");
if (threadID != threadBean.getThreadID()) {
    throw new AssertionException("2 threadID are not the same.");
}
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <%if (onlineUser.isMember()) {%>
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a>&nbsp;&raquo;&nbsp;
    <%}%>
    [mvnforum.common.forum]: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=MyUtil.filterCategoryName(curremtCategoryBean,onlineUser,categoryParentID)%> / <%=forumName%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.common.thread]: <%=MyUtil.filterTopic(postBean1,onlineUser)%>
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
for (Iterator catIter = categoryBeans.iterator(); catIter.hasNext(); ) {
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

<%if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr>
    <td valign="bottom">
      <span class="messageText">[mvnforum.user.search.thread_id]: <%= threadBean.getThreadID()%></span><br/>
      <span class="messageText">[mvnforum.common.thread.status]: <span class="<%=(threadBean.getThreadStatus()==ThreadBean.THREAD_STATUS_DEFAULT)?"":"warning"%>"><%=getThreadStatusName(threadBean.getThreadStatus())%></span></span><br/>
      <%if(currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_DEFAULT) {%>
      <span class="messageText">[mvnforum.common.forum.status]: <span class="warning"><%=getForumStatusName(currentForumBean.getForumStatus())%></span></span><br/>
      <% } %>
      <span class="hightlight">[mvnforum.user.viewthread.total_posts]: <%=numberOfPosts%></span>
      <%@ include file="inc_pager.jsp"%>
    </td>
    <td valign="bottom" align="right">
<%if ( permission.canModerateThread(forumID) && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
       && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED)) {%>
  <%if (pendingPostCount > 0) {%>
    <a class="command" href="moderatependingposts?thread=<%=threadID%>">
    &#91;[mvnforum.user.viewthread.link.moderate_pending_posts] <span class="pendingyes">(<%=pendingPostCount%>)</span>]
    </a>
  <%}%>
    <a class="command" href="editthreadstatus?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.edit_thread_status]]</a>
<%}%>
<%if ( (permission.canDeletePost(forumID) || (threadBean.getMemberName().equals(memberName)) )
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED  || permission.canModerateThread(forumID))
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED   || permission.canModerateThread(forumID)) ) {%>
<%-- @todo: Isn't there canDeleteThread() ? --%>
    <a class="command" href="deletethread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.delete_thread]]</a>
    <a class="command" href="movethread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.move_thread]]</a><br/>
<%}%>
    <% if (!onlineUser.isGuest()){%> <a class="command" href="addfavoritethreadprocess?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.add_favorite_thread]]</a><%}%>
    <% if (permission.canAddPoll(currentForumBean.getForumID())) {%>
    <a class="command" href="addwatchprocess?thread=<%=threadID%>&WatchSelector=3">&#91;[mvnforum.user.viewthread.link.watch_this_thread]]</a>
    <%}%>
    <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddThread(forumID)) && (currentForumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT)  ) { %>
    <a class="command" href="addpost?forum=<%=forumID%>">&#91;[mvnforum.user.viewthread.link.new_thread]]</a>
    <a class="command" href="copythread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.copy_thread]]</a>
    <% }//if can new post%>
    </td>
  </tr>
</table>
<%}%>

<%if (onlineUser.isMember()) {%>
  <table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="theader">
    <td width="155" align="center" nowrap>[mvnforum.common.post.author]</td>
    <td align="center">
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td nowrap>
            <%if (previousTopic != 0) {%>
            <a href="viewthread?thread=<%=previousTopic%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/left.gif" border="0" alt="[mvnforum.user.viewthread.link.previous_thread]" title="[mvnforum.user.viewthread.link.previous_thread]"></a>
            <%}%>
          </td>
          <td class="theader" width="100%" align="center">
          [mvnforum.user.viewthread.has_been_viewed] <font color="Aqua"><%=threadBean.getThreadViewCount()+1%></font> [mvnforum.user.viewthread.times] [mvnforum.user.viewthread.has] <font color="Yellow"><%=numberOfPosts-1%></font>
            <%if (numberOfPosts-1 == 1) {%>[mvnforum.user.viewthread.reply]<%} else {%>[mvnforum.user.viewthread.replies]<%}%>
          </td>
          <td nowrap>
            <%if (nextTopic != 0) {%>
            <a href="viewthread?thread=<%=nextTopic%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/right.gif" border="0" alt="[mvnforum.user.viewthread.link.next_thread]" title="[mvnforum.user.viewthread.link.next_thread]"></a>
            <%}%>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
<%}%>

<%
int i = 0;
for (Iterator iterator = postBeans.iterator(); iterator.hasNext(); ) {
    PostBean postBean = (PostBean)iterator.next();
    MemberBean  memberBean = postBean.getMemberBean();
    if ( (memberBean!=null) && (postBean.getMemberID()!=memberBean.getMemberID()) ) {
        throw new AssertionException("Member info and Post info don't match!");
    }
    i++;
    String color;
    if (postBean.getParentPostID() == 0) {
      color = "trow0";
    } else {
        if ((i%2) != 0) {
          color = "trow1";
        } else {
          color = "trow2";
        }
    }
%>

<%if (onlineUser.isMember()) {%>
<pg:item>
<a name="<%=postBean.getPostID()%>"></a>
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="<%=color%>">
    <td width="155" rowspan="2" valign="top" nowrap>
      <% if ( (memberBean!=null) && (memberBean.getMemberID()!=0) && (memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_GUEST) ) {%>
        <%if (memberBean.getMemberGender()==1) {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]">
        <%} else {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="[mvnforum.common.member.female]" title="[mvnforum.common.member.female]">
        <%}%>
        <a href="viewmember?memberid=<%=memberBean.getMemberID()%>" class="memberName"><%=memberBean.getMemberName()%></a>
        <br/>
        <%--
        <%=(memberBean.getMemberTitle().length() > 0) ? memberBean.getMemberTitle() : MyUtil.getMemberTitle(memberBean.getMemberPostCount())%>
        <br/>
        --%>
        <% if (memberBean.getMemberAvatar().length() > 0 && MVNForumConfig.getEnableAvatar() ) { %>
        <div align="center"><img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="[mvnforum.common.member.avatar.has_avatar]" title="[mvnforum.common.member.avatar.has_avatar]"></div>
        <% } else { %>
        <p>
        <% } %>
        <br/>
        <%--
        <%=memberBean.getMemberCountry()%><br/>
        [mvnforum.user.viewthread.joined]: <b><%=onlineUser.getGMTDateFormat(memberBean.getMemberCreationDate())%></b><br/>
        [mvnforum.common.post_count]: <b><%=memberBean.getMemberPostCount()%></b><br/>
        --%>
        [mvnforum.common.groups]:<br/>
        <%
          Collection memberGroups = DAOFactory.getMemberGroupDAO().getGroups_forMember(memberBean.getMemberID());
          for (Iterator itg = memberGroups.iterator(); itg.hasNext(); ) {
              MemberGroupBean memberGroupBean = (MemberGroupBean)itg.next();
              GroupsBean groupsBean = DAOFactory.getGroupsDAO().getBean(memberGroupBean.getGroupID());%>
           <font color="#008000"> - <%=groupsBean.getGroupName()%></font><br/>

         <%}%>
        <br/>
        [mvnforum.common.member.online_status]: <%if ( onlineUserManager.isUserOnline(memberBean.getMemberName()) ) {%><font color="#008000">[mvnforum.common.member.online]</font><%} else {%>[mvnforum.common.member.offline]<%}%>
      <%} else {%>
        <%-- @todo: replace alt string in next <img> --%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/nogender.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]">
        <%if (memberBean==null) {%>
          <%=MVNForumConfig.getDefaultGuestName()%>
        <%} else {%>
          <span class="memberName"><%=memberBean.getMemberName()%></span>
          <br/>
          <%if (memberBean.getMemberTitle()!=null) {%><%=memberBean.getMemberTitle()%><%}%>
          <br/>
          <%if (memberBean.getMemberAvatar().length()>0 && MVNForumConfig.getEnableAvatar()) {%>
            <div align="center"><img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="[mvnforum.common.member.avatar.has_avatar]" title="[mvnforum.common.member.avatar.has_avatar]"></div>
          <%}%>
        <%}%>
      <%}%>
    </td>
    <td valign="top">
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td width="100%" rowspan="3" valign="top" class="messageTextBold">
            <%if ( ( (permission.canEditPost(forumID)) || ((memberBean!=null) && (memberBean.getMemberID()==memberID)) )
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED || permission.canModerateThread(forumID))
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED || permission.canModerateThread(forumID) )) {%>
              <% if ( MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID) ) { %>
              <a href="addattachment?post=<%=postBean.getPostID()%>&offset=<%=offset%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/attach.gif" border="0" alt="[mvnforum.user.viewthread.link.attach_file]" title="[mvnforum.user.viewthread.link.attach_file]"></a>&nbsp;&nbsp;
              <%}%>
              <a href="editpost?post=<%=postBean.getPostID()%>&offset=<%=offset%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/edit.gif" border="0" alt="[mvnforum.user.viewthread.link.edit_post]" title="[mvnforum.user.viewthread.link.edit_post]"></a>&nbsp;&nbsp;
            <%}%>
            <%if (postBean.getPostIcon().length() > 0) {
                out.print(EnableEmotionFilter.filter(postBean.getPostIcon() + "&nbsp;&nbsp;", ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR));
            }%>
            <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
          </td>
          <td align="right" valign="top" nowrap>
          <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddPost(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED) ) {%>
          <a class="command" href="addpost?parent=<%=postBean.getPostID()%>">[mvnforum.user.viewthread.link.reply_post]</a><br/>
          <a class="command" href="addpost?parent=<%=postBean.getPostID()%>&quote=yes">[mvnforum.user.viewthread.link.reply_with_quote]</a>
          <% }//if can new post%>
          </td>
        </tr>
        <%  int threadDestID = MyUtil.getReferenceThreadID(threadID, postBean.getPostID());
            if ( threadDestID > 0) {
                ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(threadDestID);
                ForumBean forumDestBean = DAOFactory.getForumDAO().getBean(threadDestBean.getForumID());
                if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddPost(forumID))
                    && (forumDestBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                    && (threadDestBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE)
                    && (threadDestBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(forumID))
                    && (threadDestBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED)
                    && (forumDestBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED) ) {%>
        <tr>
          <td align="right" valign="top" nowrap>
            <a class="command" href="transferpost?parent=<%=postBean.getPostID()%>&thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.transfer_post]]</a>
          </td>
        </tr>
        <%}}%>
        <% if (postBean.getParentPostID() != 0 && MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddThread(forumID))
                && (currentForumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) && permission.canModerateThread(forumID)){ %>
        <tr>
          <td align="right" valign="top" nowrap>
            <a class="command" href="mergepost?forum=<%=forumID%>&parent=<%=postBean.getPostID()%>&thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.merge_post]]</a>
          </td>
        </tr>
        <%}%><%if ( ( (permission.canDeletePost(forumID)) || ((memberBean!=null) && (memberBean.getMemberID()==memberID)) )
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED || permission.canModerateThread(forumID))
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED) ) {%>
        <tr>
          <td align="right" valign="top" nowrap>
          <%if (postBean.getParentPostID() == 0) {%>
            <a class="command" href="deletethread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.delete_thread]]</a>
          <%} else {%>
            <a class="command" href="deletepost?post=<%=postBean.getPostID()%>">&#91;[mvnforum.user.viewthread.link.delete_post]]</a>
          <%}%>
          </td>
        </tr>
<%}%>
      </table>

<% boolean messageInput = true;
if (postBean.getParentPostID() == 0) {
    String template = MyUtil.getFormTemplate(currentForumBean.getForumForm());
    String formFields = "";
    if (postBean.getFormFields() != null) formFields = postBean.getFormFields();
    session.setAttribute("threadModerator",new Boolean(permission.canModerateThread(forumID)));
    session.setAttribute("formFields",formFields);
    session.setAttribute("forumID",new Integer(forumID));
    session.setAttribute("mode","output");
%>
   <jsp:include page="<%=template%>"/>
    <%messageInput = ((Boolean)session.getAttribute("messageInput")).booleanValue();
}
threadDestID = 0;
int postDestID = 0;
try {
    if (postBean.getParentPostID() == 0 && threadBean.getReferenceThreadID() != 0) {
        ThreadBean threadDestBean = DAOFactory.getThreadDAO().getBean(threadBean.getReferenceThreadID());
        threadDestID = threadBean.getReferenceThreadID();
    } else if (postBean.getParentPostID() != 0 && postBean.getReferencePostID() != 0) {
        PostBean postDestBean = DAOFactory.getPostDAO().getPost(postBean.getReferencePostID());
        threadDestID = postDestBean.getThreadID();
        postDestID = postBean.getReferencePostID();
    }
} catch(ObjectNotFoundException obje) {
}
if (threadDestID != 0) {
%>
<hr size="1" noshade>
<a href="viewthread?thread=<%=threadDestID %><%if (postDestID > 0){%>#<%=postDestID%><%}%>">[mvnforum.common.reference]</a><BR>
    <%
}
if (messageInput) {%>
<hr size="1" noshade>
    <%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID(),categoryParentID)%>
    <%if (postBean.getParentPostID() == 0 && MyUtil.isThread(threadBean, ThreadBean.THREAD_TYPE_COMPETITION) && currentForumBean.getForumType() == ForumBean.FORUM_TYPE_COMPETITION) {%>
    <form action="viewthread" method="post" name="voteform">
      <input type="hidden" name="thread" value="<%=threadID %>">
      <input type="hidden" name="vote" value="yes">
      <input type="button" name="votebutton" value="[mvnforum.common.vote]" onclick="javascript:VoteForm()" class="mainoption">
      <select name="rating">
        <option value="6">******</option>
				<option value="5">*****</option>
				<option value="4">****</option>
				<option value="3">***</option>
				<option value="2">**</option>
				<option value="1" selected>*</option>
			</select>
    </form>
    <% } %>

<%} else { %>
      <br/>
<%}
      Collection attachBeans = postBean.getAttachmentBeans();
      if (attachBeans != null) {
        for (Iterator attachIter = attachBeans.iterator(); attachIter.hasNext(); ) {
            AttachmentBean attachBean = (AttachmentBean)attachIter.next();
            boolean edit = false;
        %>
          ----------------------------------------<br/>
<%if ( ( (permission.canDeletePost(forumID)) || ((memberBean!=null) && (memberBean.getMemberID()==memberID)) )
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_LOCKED)
                   && (currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_LOCKED)
                   && (threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_DELETE || permission.canModerateThread(forumID))
                   && ((threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_ACCEPTED) || permission.canModerateThread(forumID))
                   && ((threadBean.getThreadStatus()!=ThreadBean.THREAD_STATUS_CLOSED) || permission.canModerateThread(forumID))
                   && ((currentForumBean.getForumStatus()!=ForumBean.FORUM_STATUS_CLOSED) || permission.canModerateThread(forumID) )) {%>
<%-- @todo: or it should be canEditPost(forumID) ? --%>
          <a class="command" href="deleteattachment?attach=<%=attachBean.getAttachID()%>&offset=<%=offset%>">&#91;[mvnforum.common.action.delete]]</a>&nbsp;
          <% edit = true;
}%>
        <% if (attachBean.getAttachOption() == 1 && edit) {%>
          <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/edit.gif" border="0" alt="[mvnforum.common.work]">
        <%} else { %>
          <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/attach.gif" border="0" alt="[mvnforum.common.attachment]">
        <%}%>
          <a class="command" href="getattachment?attach=<%=attachBean.getAttachID()%>&edit=<%=edit%>" target="_self"><%=attachBean.getAttachFilename()%></a>
          (<%=attachBean.getAttachFileSize()%> bytes)
          ([mvnforum.user.viewthread.download_count]: <%=attachBean.getAttachDownloadCount()%>)
          <%if (attachBean.getAttachDesc().length() > 0 && attachBean.getAttachOption() == 0) {%>(<%=MyUtil.filter(attachBean.getAttachDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, true/*URL*/,onlineUser)%>)<%}%>
          <% MemberBean memberAttachBean = DAOFactory.getMemberDAO().getMember_forViewCurrentMember(attachBean.getMemberID()); %>
          ([mvnforum.user.viewthread.creator] <a href="viewmember?member=<%=memberAttachBean.getMemberName()%>" class="memberName"><%=memberAttachBean.getMemberName()%></a> [mvnforum.common.at] <%=onlineUser.getGMTTimestampFormat(attachBean.getAttachModifiedDate())%>)
          <%if (attachBean.getAttachMimeType().startsWith("image/") && permission.canGetAttachment(forumID)) {%></br><img src="getattachment?attach=<%=attachBean.getAttachID()%>" alt="<%=attachBean.getAttachFilename()%>" title="<%=attachBean.getAttachFilename()%>" border="0"><%}%>
          <!--<%if (attachBean.getAttachMimeType().startsWith("video/x-ms-wmv") && permission.canGetAttachment(forumID)) {%></br><embed autostart="false" width="320" height="300" src="getattachment?attach=<%=attachBean.getAttachID()%>" alt="<%=attachBean.getAttachFilename()%>" title="<%=attachBean.getAttachFilename()%>" border="0"><%}%>-->
          <br/>
        <%
        }
      }
      if (memberBean!=null) {
          String signature = MyUtil.filter(memberBean.getMemberSignature(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser);
          if (signature.length() > 0) { %>
            ----------------------------------------<br/>
            <%=signature%>
          <%}
        }%>

      <%if(postBean.getPostEditCount() > 0) {%>
        ----------------------------------------<br/>
        &#91;[mvnforum.user.viewthread.edit] <%=postBean.getPostEditCount()%> [mvnforum.user.viewthread.times],
        [mvnforum.user.viewthread.last_edit_by] <a href="viewmember?member=<%=postBean.getLastEditMemberName()%>" class="memberName"><%=postBean.getLastEditMemberName()%></a> [mvnforum.common.at] <%=onlineUser.getGMTTimestampFormat(postBean.getPostLastEditDate())%>]
      <%}%>
    </td>
  </tr>
  <tr class="<%=color%>">
    <td>
      <table class="<%=color%>" width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td nowrap>
          &#91;<%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%>]
          <%if ( permission.canAdminSystem() ) {%>
            <%if(postBean.getPostEditCount() > 0) { /* has edited*/%>
              &#91;[mvnforum.user.viewthread.first]: <font color="red"><%=postBean.getPostCreationIP()%></font> - [mvnforum.user.viewthread.last]: <font color="red"><%=postBean.getPostLastEditIP()%></font>]
            <%} else {/* never been edited*/%>
              &#91;<font color="red"><%=postBean.getPostCreationIP()%></font>]
            <%}%>
          <%}%>
            <a href="printpost?post=<%=postBean.getPostID()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/printer.gif" border="0" alt="[mvnforum.user.viewthread.link.print_post]" title="[mvnforum.user.viewthread.link.print_post]"></a>
          </td>
          <td width="100%">
            <%if (memberBean!=null) {%>
                <%if (memberBean.getMemberYahoo().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a><%}%>
                <%if (memberBean.getMemberAol().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a><%}%>
                <%if (memberBean.getMemberIcq().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a><%}%>
                <%if ((memberBean.getMemberHomepage().length() > 0) && (memberBean.getMemberHomepage().equals("http://")==false)) {%>&nbsp;&nbsp;&nbsp;<a href="<%=memberBean.getMemberHomepage_http()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/www.gif" border="0" alt="<%=memberBean.getMemberHomepage()%>" title="<%=memberBean.getMemberHomepage()%>"></a><%}%>
                <%if (memberBean.getMemberEmailVisible() == 1) {
                    if (onlineUser.isGuest()) {%>
                        &nbsp;&nbsp;&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/email.gif" border="0" alt="[mvnforum.common.member.email.hidden_to_guest]" title="[mvnforum.common.member.email.hidden_to_guest]">
                  <%} else { %>
                        &nbsp;&nbsp;&nbsp;<a href="mailto:<%=memberBean.getMemberEmail()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/email.gif" border="0" alt="<%=memberBean.getMemberEmail()%>" title="<%=memberBean.getMemberEmail()%>"></a>
                  <%}
                }
              } else { /*guest*/%>
                &nbsp;
            <%}%>
          </td>
          <td nowrap>
            <a href="#<%=postBean.getPostID()%>">&#91;[mvnforum.user.viewthread.current_link]]</a>
            <%--
            <%if (onlineUser.isGuest()) {%>
              <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/threat.gif" border="0" alt="[mvnforum.user.viewthread.report_need_login]" title="[mvnforum.user.viewthread.report_need_login]">
            <%} else {%>
              <a href="mailto:<%=MVNForumConfig.getWebMasterEmail()%>?subject=Report threaten message (threadid = <%=postBean.getThreadID()%> and postid = <%=postBean.getPostID()%>)"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/threat.gif" border="0" alt="[mvnforum.user.viewthread.report]" title="[mvnforum.user.viewthread.report]"></a>
            <%}%>
            --%>
            &nbsp;<a href="#"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/up.gif" border="0" alt="[mvnforum.user.viewthread.go_top]" title="[mvnforum.user.viewthread.go_top]"></a>&nbsp;
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
</pg:item>
<%} else if (threadBean.getThreadStatus() == ThreadBean.THREAD_STATUS_CLOSED){%>
  <table align="center" border="0" cellpadding="0" cellspacing="0" width="95%">
  <!-- Left section -->
  <% if (postBean.getParentPostID() == 0) {%>
    <td width="20%" valign="top">
    <%@ include file="navigation.jsp"%>
    </td>
  <!-- End of left section -->
    <td style="width: 5px;">&nbsp;&nbsp;</td>
  <!-- Center section -->
    <td width="80%" valign="top">
  <%}%>
  <table class="tborder" border="0" cellpadding="2" cellspacing="1" width="100%">
  <tr>
    <td <% if (postBean.getParentPostID() == 0) {%>align="center" class="<%=MyUtil.getTopicClass(DAOFactory.getCategoryDAO().getBean(currentForumBean.getCategoryID()))%>"<%} else {%>class="trow2"<%}%>><font size="2">
    <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
    </td>
  </tr>
  <tr>
    <td class="trow1">
    <%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID(),categoryParentID)%>
    <%if (postBean.getParentPostID() == 0 && MyUtil.isThread(threadBean, ThreadBean.THREAD_TYPE_COMPETITION) && currentForumBean.getForumType() != ForumBean.FORUM_TYPE_COMPETITION) {%>
    <form action="viewthread" method="post" name="voteform">
      <input type="hidden" name="thread" value="<%=threadID %>">
      <input type="hidden" name="vote" value="yes">
      <input type="button" name="votebutton" value="[mvnforum.common.vote]" onclick="javascript:VoteForm()" class="mainoption">
      <select name="rating">
        <option value="6">******</option>
				<option value="5">*****</option>
				<option value="4">****</option>
				<option value="3">***</option>
				<option value="2">**</option>
				<option value="1" selected>*</option>
			</select>
    </form>
    </form>
    <% } %>
  </td></tr>
  </table></br>
<%}%>
<% }//for %>
<% if (onlineUser.isMember()) {%>
  </td>
<%}%>

<% if (onlineUser.isMember()) {%>
<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
    <td align="right">
      <a class="command" href="printthread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.print_thread]]</a>
      <%--
      <a class="command" href="mailthread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.mail_thread]]</a>
      --%>
    <% if (MVNForumConfig.getEnableNewPost() && (!onlineUser.isGuest() && permission.canAddThread(forumID)) && (currentForumBean.getForumStatus()==ForumBean.FORUM_STATUS_DEFAULT) ) { %>
      <a class="command" href="addpost?forum=<%=forumID%>">&#91;[mvnforum.user.viewthread.link.new_thread]]</a>
      <a class="command" href="copythread?thread=<%=threadID%>">&#91;[mvnforum.user.viewthread.link.copy_thread]]</a>
    <% }//if can new post%>
    </td>
  </tr>
</table>
<%}%>
</pg:pager>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
