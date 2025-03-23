<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/mywatch.jsp,v 1.2 2004/09/24 14:23:16 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.2 $
 - $Date: 2004/09/24 14:23:16 $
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
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.util.StringUtil" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.mywatch.title]</title>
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
    <a class="nav" href="myprofile">[mvnforum.user.header.my_profile]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.mywatch.title]
    </td>
  </tr>
</table>
<br/>

<%
Collection globalWatchBeans = (Collection) request.getAttribute("GlobalWatchBeans");
Collection categoryWatchBeans = (Collection) request.getAttribute("CategoryWatchBeans");
Collection forumWatchBeans = (Collection) request.getAttribute("ForumWatchBeans");
Collection threadWatchBeans = (Collection) request.getAttribute("ThreadWatchBeans");

CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    [mvnforum.user.mywatch.guide]<br>
    <%if (globalWatchBeans.size()==0) {%>
    [mvnforum.common.prompt.choose_tasks]<br/>
    <a class="command" href="addwatch">[mvnforum.user.mywatch.add_watch]</a><br/>
    <%}%>
    </td>
  </tr>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">[mvnforum.user.mywatch.my_global_watch]:
    <%if(globalWatchBeans.size()>=1){%>[mvnforum.common.yes]<%}else{%>[mvnforum.common.no]<%}%>
    </td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.user.mywatch.my_global_watch]</td>
    <td align="center">[mvnforum.user.mywatch.start_on]</td>
    <td align="center">[mvnforum.user.mywatch.last_sent]</td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center">[mvnforum.common.action.delete]</td>
  </tr>
<%if (globalWatchBeans.size() == 1) {
    Iterator globalIterator = globalWatchBeans.iterator();
    WatchBean watchBean = (WatchBean) globalIterator.next();
%>
  <tr class="trow1">
    <td><b>[mvnforum.user.mywatch.my_global_watch]</b></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchCreationDate())%></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchLastSentDate())%></td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">[mvnforum.common.action.delete]</a></td>
  </tr>
<%} else {%>
  <tr class="trow1"><td colspan="8" align="center">[mvnforum.user.mywatch.no_global_watch]</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">[mvnforum.user.mywatch.my_category_watch] (<%=categoryWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.common.category]</td>
    <td align="center">[mvnforum.user.mywatch.start_on]</td>
    <td align="center">[mvnforum.user.mywatch.last_sent]</td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center">[mvnforum.common.action.delete]</td>
  </tr>
<%
boolean odd = false;
for (Iterator catIterator = categoryWatchBeans.iterator(); catIterator.hasNext(); ) {
    WatchBean watchBean = (WatchBean)catIterator.next();
    CategoryBean categoryBean = categoryCache.getBean(watchBean.getCategoryID());
    odd = !odd;
%>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td>
      <b><%=MyUtil.filterCategoryName(categoryBean,onlineUser)%></b><br/>
      <%=MyUtil.filter(categoryBean.getCategoryDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchCreationDate())%></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchLastSentDate())%></td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">[mvnforum.common.action.delete]</a></td>
  </tr>
<%
}//for
if (categoryWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">[mvnforum.user.mywatch.no_category_watch]</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">[mvnforum.user.mywatch.my_forum_watch] (<%=forumWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>[mvnforum.common.forum]</td>
    <td align="center">[mvnforum.user.mywatch.start_on]</td>
    <td align="center">[mvnforum.user.mywatch.last_sent]</td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center">[mvnforum.common.action.delete]</td>
  </tr>
<%
odd = false;
for (Iterator forumIterator = forumWatchBeans.iterator(); forumIterator.hasNext(); ) {
    WatchBean watchBean = (WatchBean)forumIterator.next();
    ForumBean forumBean = forumCache.getBean(watchBean.getForumID());
    odd = !odd;
%>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td>
      <b><%=forumBean.getForumName()%></b><br>
      <%=MyUtil.filter(forumBean.getForumDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchCreationDate())%></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchLastSentDate())%></td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <% if (permission.canDeletePoll(forumBean.getForumID())) {%>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">[mvnforum.common.action.delete]</a></td>
    <%} else {%>
    <td align="center"> </td>
    <%}%>
  </tr>
<%
}//for
if (forumWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">[mvnforum.user.mywatch.no_forum_watch]</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">[mvnforum.user.mywatch.my_thread_watch] (<%=threadWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="3">[mvnforum.common.thread]</td>
    <td align="center">[mvnforum.user.mywatch.start_on]</td>
    <td align="center">[mvnforum.user.mywatch.last_sent]</td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <td align="center">[mvnforum.common.action.delete]</td>
  </tr>
<%
odd = false;
for (Iterator threadIterator = threadWatchBeans.iterator(); threadIterator.hasNext(); ) {
    WatchBean watchBean = (WatchBean)threadIterator.next();
    ThreadBean threadBean = watchBean.getThreadBean();
    odd = !odd;
%>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td width="16"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=MyUtil.getThreadIconName(onlineUser.getLastLogonTimestamp().getTime(), threadBean.getThreadLastPostDate().getTime(), threadBean.getThreadReplyCount()+1)%>" border="0"></td>
    <td width="16"><b><%=threadBean.getThreadID()%></b></td>
    <%--<td width="16"><%=EnableEmotionFilter.filter(threadBean.getThreadIcon(), ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR)%></td>--%>
    <td>
      <a class="messageTopic" href="viewthread?thread=<%=threadBean.getThreadID()%>">
      <%=MyUtil.filter(threadBean.getThreadTopic(), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
      </a><br/>
      <%=MyUtil.filter(StringUtil.getShorterString(threadBean.getThreadBody()), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
    </td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchCreationDate())%></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchLastSentDate())%></td>
    <td align="center">[mvnforum.common.action.edit]</td>
    <% if (permission.canDeletePoll(threadBean.getForumID())) {%>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">[mvnforum.common.action.delete]</a></td>
    <%} else {%>
    <td align="center"> </td>
    <%}%>
  </tr>
<%
}//for
if (threadWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">[mvnforum.user.mywatch.no_thread_watch]</td></tr>
<%}%>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
