<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/copythread.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="java.util.*,
                 com.mvnforum.MVNForumConfig,
                 com.mvnforum.auth.MVNForumPermission" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    <%if (MVNForumConfig.getEnablePassword()) {%>
    pw2md5(document.submitform.MemberMatkhau, document.submitform.md5pw);
    <%}%>
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  <%if (MVNForumConfig.getEnablePassword()) {%>
  if (isBlank(document.submitform.destforum, "[mvnforum.user.copythread.destinationforum]")) return false;
  if (isBlank(document.submitform.MemberMatkhau, "[mvnforum.common.prompt.current_password]")) return false;
  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("[mvnforum.common.js.prompt.invalidlongpassword]");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  <%}%>

  return true;
}
</script>
<html [mvnforum.common.i18n.html_dir]>

<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.copythread.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<%@ include file="header.jsp"%>
<br/>

<%
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();

ThreadBean threadBean = (ThreadBean)request.getAttribute("ThreadBean");
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();

int forumID = threadBean.getForumID();
String forumName = forumCache.getBean(forumID).getForumName();
int forumForm = forumCache.getBean(forumID).getForumForm();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.common.forum]: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.copythread.title]: <%=threadBean.getThreadTopic()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning"><%if (MVNForumConfig.getEnablePassword()) {%>[mvnforum.user.copythread.guide]<%}else{%>[mvnforum.user.copythread.guide_nopassword]<%}%></td>
  </tr>
</table>
<br/>
<form action="copythreadprocess" method="post" name="submitform">
<input type="hidden" name="thread" value="<%=threadBean.getThreadID()%>">
<input type="hidden" name="md5pw" value="">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.copythread.prompt]</td>
  </tr>
  <tr class="trow1">
    <td width="35%">[mvnforum.common.thread.topic]</td>
    <td><%=threadBean.getThreadTopic()%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">[mvnforum.common.thread.body]</td>
    <td><%=MyUtil.filter(threadBean.getThreadBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.post_count]</td>
    <td class="messageTextBoldBlue"><%=numberOfPosts%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.user.copythread.destinationforum]</td>
    <td>
      <select name="destforum">
        <option value="">[mvnforum.common.prompt.choose_forum]</option>
<%
for (Iterator catIter = catBeans.iterator(); catIter.hasNext(); ) {
    CategoryBean catBean = (CategoryBean)catIter.next();
    int catID = catBean.getCategoryID();
    int forumsInCurrentCat = forumCache.getNumberOfBeans(catID);
    if (forumsInCurrentCat == 0) continue;
    int forumCount = 0;
    for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIter.next();
        if (forumBean.getCategoryID() != catID) continue;
        if (permission.canAddThread(forumBean.getForumID()) && forumForm == forumBean.getForumForm()) {
            forumCount ++;
            if (forumCount == 1) {%>
        <option value=""></option>
        <option value=""><%=MyUtil.filterCategoryName(catBean,onlineUser)%></option>
        <option value="">---------------------------------</option>
            <%}%>
        <option value="<%=forumBean.getForumID()%>">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
<%      } //if
    } // for forum
}// for category %>
      </select>
    </td>
  </tr>
  <%if (MVNForumConfig.getEnablePassword()) {%>
  <tr class="trow2">
    <td>[mvnforum.common.prompt.current_password]</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%}%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="[mvnforum.user.copythread.button.copy_thread]" onclick="javascript:SubmitForm()" class="mainoption">
    <input type="reset" value="[mvnforum.common.button.go_back]" onclick="javascript:history.back(1)" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
