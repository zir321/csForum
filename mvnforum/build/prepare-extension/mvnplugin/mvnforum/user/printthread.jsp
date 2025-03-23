<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/printthread.jsp,v 1.4 2004/11/15 16:27:11 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.4 $
 - $Date: 2004/11/15 16:27:11 $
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
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.util.DateUtil" %>
<%@ page import="net.myvietnam.mvncore.exception.AssertionException" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
ThreadBean threadBean  = (ThreadBean)request.getAttribute("ThreadBean");
Collection postBeans = (Collection)request.getAttribute("PostBeans");

int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
int previousTopic = ((Integer)request.getAttribute("PreviousTopic")).intValue();
int nextTopic     = ((Integer)request.getAttribute("NextTopic")).intValue();

int memberPostsPerPage = onlineUser.getPostsPerPage();
boolean printAll = ParamUtil.getParameterBoolean(request, "printall");
%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.printthread.title] - <%=threadBean.getThreadTopic()%></title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<br/>
<table width="98%" border="0" cellspacing="1" cellpadding="0" align="center">
  <tr>
    <td>
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images<%=contextPath%>_logo.gif" border="0" alt="<%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%>" title="<%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%>">
    </td>
  </tr>
</table>
<br/>

<%
// current offset, use to remember offset state after we update any post
int offset1 = 0;
try {
    offset1 = ((Integer)request.getAttribute("pager.offset")).intValue();
} catch (Exception e) {
    // do nothing
}

ForumCache forumCache = ForumCache.getInstance();

int forumID = threadBean.getForumID();
String forumName = forumCache.getBean(forumID).getForumName();

int threadID = ParamUtil.getParameterInt(request, "thread");
if (threadID != threadBean.getThreadID()) {
    throw new AssertionException("2 threadID are not the same.");
}
%>

<pg:pager
  url="printthread"
  items="<%= numberOfPosts %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "[mvnforum.common.numberof.posts]"; %>
<%-- keep track of preference --%>
<pg:param name="thread"/>

<table width="98%" cellspacing="0" cellpadding="5" align="center">
  <tr class="nav">
    <td width="100%" colspan="2" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a><br/>
    &raquo;&nbsp;
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a><br/>
    &raquo;&nbsp;&raquo;&nbsp;
    [mvnforum.common.forum]: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a><br/>
    &raquo;&nbsp;&raquo;&nbsp;&raquo;&nbsp;
    [mvnforum.common.thread]: <a class="nav" href="viewthread?thread=<%=threadID%>"><%=threadBean.getThreadTopic()%></a>
    </td>
  </tr>
  <tr class="messageText">
    <td valign="bottom">
      [mvnforum.user.printthread.print_at] <b><%=onlineUser.getGMTTimestampFormat(DateUtil.getCurrentGMTTimestamp())%></b>
    </td>
    <td align="right">
      <%@ include file="inc_pager.jsp"%>
    <% if (!printAll) { %>
      <a class="pager" href="printthread?thread=<%=threadID%>&printall=yes">[mvnforum.user.printthread.print_all_posts]</a>
    <% } %>
    </td>
  </tr>
</table>
<%
int i = 0;
for (Iterator iterator = postBeans.iterator(); iterator.hasNext(); ) {
    PostBean postBean = (PostBean)iterator.next();
    MemberBean  memberBean = postBean.getMemberBean();
    if ( (memberBean!=null) && (postBean.getMemberID()!=memberBean.getMemberID()) ) {
        throw new AssertionException("Member info and Post info don't not match!");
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
<table class="tborder" width="98%" cellspacing="1" cellpadding="5" align="center">
  <tr class="<%=color%>">
    <td>
      [mvnforum.common.post.post_by] <b><%=postBean.getMemberName()%></b>
      [mvnforum.common.at] <b><%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%></b>
    </td>
  </tr>
  <tr class="<%=color%>">
    <td valign="top">
      <%if (postBean.getPostIcon().length() > 0) {
          out.print(EnableEmotionFilter.filter(postBean.getPostIcon() + "&nbsp;&nbsp;", ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR));
      }%>
      <b><%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%></b><br/>
      <%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID())%>
      <%
      Collection attachBeans = postBean.getAttachmentBeans();
      if (attachBeans != null) {
        for (Iterator attachIter = attachBeans.iterator(); attachIter.hasNext(); ) {
            AttachmentBean attachBean = (AttachmentBean)attachIter.next();
            int keyID = attachBean.getAttachID() + forumID * 2 + postBean.getPostID()*3;
        %>
          ----------------------------------------<br/>
          <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/attach.gif" border="0" alt="[mvnforum.common.attachment]">
          <a class="command" href="getattachment?attach=<%=attachBean.getAttachID()%>&key=<%=keyID%>"><%=attachBean.getAttachFilename()%></a>
          (<%=attachBean.getAttachFileSize()%> bytes)
          ([mvnforum.user.viewthread.download_count]: <%=attachBean.getAttachDownloadCount()%>)
          <%if (attachBean.getAttachDesc().length() > 0) {%>(<%=MyUtil.filter(attachBean.getAttachDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, true/*URL*/,onlineUser)%>)<%}%><br/>
          <%if (attachBean.getAttachMimeType().startsWith("image/") && permission.canGetAttachment(forumID)) {%><img src="getattachment?attach=<%=attachBean.getAttachID()%>" alt="<%=attachBean.getAttachFilename()%>" title="<%=attachBean.getAttachFilename()%>" border="0"><%}%>
          <br/>
        <%
        }
      }
      %>
      <%if (memberBean!=null) {
          String signature = MyUtil.filter(memberBean.getMemberSignature(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser);
          if (signature.length() > 0) { %>
            ----------------------------------------<br/>
            <%=signature%>
          <%}
        }%>
    </td>
  </tr>
</table>
<br/>
<% }//for %>

<table width="98%" align="center">
  <tr>
    <td align="right">
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

</pg:pager>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
