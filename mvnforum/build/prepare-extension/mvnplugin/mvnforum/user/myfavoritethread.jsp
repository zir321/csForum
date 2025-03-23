<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/myfavoritethread.jsp,v 1.3 2004/10/25 13:28:10 Ziska Exp $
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
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.myfavoritethread.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/mvnnav.js"></script>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="myprofile">[mvnforum.user.header.my_profile]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.myfavoritethread.title]
    </td>
  </tr>
</table>
<br/>

<%
Collection threadBeans = (Collection) request.getAttribute("ThreadBeans");
ForumCache forumCache = ForumCache.getInstance();
%>
<table width="95%" align="center">
  <tr>
    <td class="hightlight">[mvnforum.user.myfavoritethread.table.desc]: <%=threadBeans.size()%></td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="3">[mvnforum.common.thread]</td>
    <td>[mvnforum.common.forum]</td>
    <td align="center">[mvnforum.common.post.author]</td>
    <td align="center">[mvnforum.common.reply_count]</td>
    <td align="center">[mvnforum.common.view_count]</td>
    <td align="center">[mvnforum.common.last_post]</td>
    <td align="center">[mvnforum.common.action.delete]</td>
  </tr>
<%
boolean odd = false;
for (Iterator iterator = threadBeans.iterator(); iterator.hasNext(); ) {
    ThreadBean threadBean = (ThreadBean)iterator.next();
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
      <a href="viewthread?thread=<%=threadBean.getThreadID()%>" class="messageTopic">
        <%=MyUtil.filter(threadBean.getThreadTopic(), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
      </a>
      <br/>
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
    <td><a href="listthreads?forum=<%=threadBean.getForumID()%>" class="messageTopic"><%=forumCache.getBean(threadBean.getForumID()).getForumName()%></a></td>
    <td align="center">
      <a href="viewmember?member=<%=threadBean.getMemberName()%>" class="memberName"><%=threadBean.getMemberName()%></a>
    </td>
    <td align="center"><%=threadBean.getThreadReplyCount()%></td>
    <td align="center"><%=threadBean.getThreadViewCount()%></td>
    <td align="center">
      <%=onlineUser.getGMTTimestampFormat(threadBean.getThreadLastPostDate())%><br>[mvnforum.common.by]
      <a href="viewmember?member=<%=threadBean.getLastPostMemberName()%>" class="memberName"><%=threadBean.getLastPostMemberName()%></a>&nbsp;
      <a href="viewthread?thread=<%=threadBean.getThreadID()%>&lastpage=yes#lastpost" class="messageTopic"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/right.gif" border="0" alt="[mvnforum.common.last]" title="[mvnforum.common.last]"></a>
    </td>
    <td align="center"><a href="deletefavoritethreadprocess?thread=<%=threadBean.getThreadID()%>" class="command">[mvnforum.common.action.delete]</a></td>
  </tr>
<%
}//for
if (threadBeans.size() == 0) {%>
  <tr class="trow1"><td colspan="9" align="center"><b>[mvnforum.user.myfavoritethread.table.no_favorite_threads]</b></td></tr>
<%}%>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
