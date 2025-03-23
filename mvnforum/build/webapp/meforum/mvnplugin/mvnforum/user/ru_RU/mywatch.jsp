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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Наблюдатель</title>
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
    <a class="nav" href="myprofile">Мой профиль</a>&nbsp;&raquo;&nbsp;
    Наблюдатель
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
    В разделе Наблюдатель вы можете управлять всеми параметрами вашего личного наблюдателя<br>
    <%if (globalWatchBeans.size()==0) {%>
    Выберите действие ниже для продолжения:<br/>
    <a class="command" href="addwatch">Добавить Наблюдателя</a><br/>
    <%}%>
    </td>
  </tr>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Глобальный Наблюдатель:
    <%if(globalWatchBeans.size()>=1){%>Да<%}else{%>Нет<%}%>
    </td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Глобальный Наблюдатель</td>
    <td align="center">Начало</td>
    <td align="center">Последнее сообщение</td>
    <td align="center">Изменить</td>
    <td align="center">Удалить</td>
  </tr>
<%if (globalWatchBeans.size() == 1) {
    Iterator globalIterator = globalWatchBeans.iterator();
    WatchBean watchBean = (WatchBean) globalIterator.next();
%>
  <tr class="trow1">
    <td><b>Глобальный Наблюдатель</b></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchCreationDate())%></td>
    <td align="center"><%=onlineUser.getGMTTimestampFormat(watchBean.getWatchLastSentDate())%></td>
    <td align="center">Изменить</td>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">Удалить</a></td>
  </tr>
<%} else {%>
  <tr class="trow1"><td colspan="8" align="center">Нет Глобальных Наблюдателей</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Наблюдатлель Категории (<%=categoryWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Категория</td>
    <td align="center">Начало</td>
    <td align="center">Последнее сообщение</td>
    <td align="center">Изменить</td>
    <td align="center">Удалить</td>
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
    <td align="center">Изменить</td>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">Удалить</a></td>
  </tr>
<%
}//for
if (categoryWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">Нет Наблюдателей Категории</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Наблюдатель Форума (<%=forumWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>Форум</td>
    <td align="center">Начало</td>
    <td align="center">Последнее сообщение</td>
    <td align="center">Изменить</td>
    <td align="center">Удалить</td>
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
    <td align="center">Изменить</td>
    <% if (permission.canDeletePoll(forumBean.getForumID())) {%>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">Удалить</a></td>
    <%} else {%>
    <td align="center"> </td>
    <%}%>
  </tr>
<%
}//for
if (forumWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">Нет Наблюдателя Форума</td></tr>
<%}%>
</table>
<br/>

<table width="95%" align="center">
  <tr>
    <td class="hightlight">Наблюдатель Темы (<%=threadWatchBeans.size()%>):</td>
  </tr>
</table>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="3">Тема</td>
    <td align="center">Начало</td>
    <td align="center">Последнее сообщение</td>
    <td align="center">Изменить</td>
    <td align="center">Удалить</td>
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
    <td align="center">Изменить</td>
    <% if (permission.canDeletePoll(threadBean.getForumID())) {%>
    <td align="center"><a href="deletewatchprocess?watch=<%=watchBean.getWatchID()%>" class="command">Удалить</a></td>
    <%} else {%>
    <td align="center"> </td>
    <%}%>
  </tr>
<%
}//for
if (threadWatchBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="8" align="center">Нет Наблюдателя Темы</td></tr>
<%}%>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
