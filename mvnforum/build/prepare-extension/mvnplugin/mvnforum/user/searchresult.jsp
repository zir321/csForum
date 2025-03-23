<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/searchresult.jsp,v 1.7 2004/10/25 13:28:10 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.7 $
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
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.searchresult.title]</title>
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
    <a class="nav" href="search">[mvnforum.user.search.title]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.searchresult.title]
    </td>
  </tr>
</table>
<br/>

<%
int totalPosts   = ((Integer)request.getAttribute("TotalPosts")).intValue();
int resultPerPage = ((Integer)request.getAttribute("rows")).intValue();
Collection postBeans = (Collection) request.getAttribute("PostBeans");
String searchText = (String) request.getAttribute("key");
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
%>

<pg:pager
  url="searchprocess"
  items="<%= totalPosts %>"
  maxPageItems="<%= resultPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.posts]"; %>
<%-- keep track of preference --%>
<pg:param name="key"/>
<pg:param name="member"/>
<pg:param name="forum"/>
<pg:param name="rows"/>
<pg:param name="FormFields"/>
<pg:param name="threadID"/>
<pg:param name="threadStatus"/>
<pg:param name="fromDate"/>
<pg:param name="toDate"/>
<pg:param name="searchArchive"/>

<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.common.post]</td>
    <td>[mvnforum.common.forum]</td>
    <td align="center">[mvnforum.common.post.post_date]</td>
  </tr>
<%
boolean odd = false;
for (Iterator iterator = postBeans.iterator(); iterator.hasNext(); ) {
    PostBean postBean = (PostBean)iterator.next();
    ForumBean forumBean =  forumCache.getBean(postBean.getForumID());
    int threadID = postBean.getThreadID();
    ThreadBean threadBean =  DAOFactory.getThreadDAO().getBean(threadID);
    CategoryBean catBean = categoryCache.getBean(forumBean.getCategoryID());
    odd = !odd;
%>
<pg:item>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td width="16"><b><%=threadBean.getThreadID()%></b></td>
    <%--<td width="16"><%=EnableEmotionFilter.filter(postBean.getPostIcon(), ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR)%></td>--%>
    <td>
      <a class="searchTopic" href="viewthread?thread=<%=postBean.getThreadID()%>#<%=postBean.getPostID()%>">
      <% String htmlText = MyUtil.getHighlightText(MyUtil.filterTopic(postBean,onlineUser),searchText);%>
      <%=MyUtil.filter(htmlText, true/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser,postBean.getPostID())%></a>
      <br/>
      <%
        String postBody = postBean.getPostBody();
        int threadDestID = 0;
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
      <a class="searchTopic" href="viewthread?thread=<%=threadDestID %><%if (postDestID > 0){%>#<%=postDestID%><%}%>">[mvnforum.common.reference]</a><BR>
      <%
         }
      %>
      <% htmlText = MyUtil.getHighlightText(StringUtil.getShorterString(postBody),searchText);%>
      <%=MyUtil.filter(htmlText, true/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser,postBean.getPostID())%>
    </td>
    <td><a class="messageTopic" href="listthreads?forum=<%=postBean.getForumID()%>"><%=MyUtil.filterCategoryName(catBean,onlineUser)%> / <%=forumBean.getForumName()%></a></td>
    <td align="center">
      <%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%><br>[mvnforum.common.by]
      <a href="viewmember?member=<%=postBean.getMemberName()%>" class="memberName"><%=postBean.getMemberName()%></a>
    </td>
  </tr>
</pg:item>
<%
}//for
if (totalPosts == 0) {
%>
  <tr class="trow1"><td colspan="4" align="center"><b>[mvnforum.user.searchresult.no_post]</b></td></tr>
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
