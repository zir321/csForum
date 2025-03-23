<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/addwatch.jsp,v 1.2 2004/09/24 14:23:16 Ziska Exp $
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
<%@ page import="java.util.*,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.addwatch.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (document.getElementById("WatchSelector1").checked == true) {
    if (isBlank(document.submitform.category, "[mvnforum.common.category]")) return false;
  } else if (document.getElementById("WatchSelector2").checked == true) {
    if (isBlank(document.submitform.forum, "[mvnforum.common.forum]")) return false;
  //} else if (document.getElementById("WatchSelector3").checked == true) {
    //if (isBlank(document.submitform.thread, "[mvnforum.common.thread]")) return false;
  }
  return true;
}
</script>

<script language="JavaScript">
function showGlobalWatch() {
    document.getElementById("WatchSelector0").checked = true;
    document.getElementById("GlobalWatch").style.display = '';
    document.getElementById("CategoryWatch").style.display = 'none';
    document.getElementById("ForumWatch").style.display = 'none';
    //document.getElementById("ThreadWatch").style.display = 'none';
}
function showCategoryWatch() {
    document.getElementById("WatchSelector1").checked = true;
    document.getElementById("GlobalWatch").style.display = 'none';
    document.getElementById("CategoryWatch").style.display = '';
    document.getElementById("ForumWatch").style.display = 'none';
    //document.getElementById("ThreadWatch").style.display = 'none';
}
function showForumWatch() {
    document.getElementById("WatchSelector2").checked = true;
    document.getElementById("GlobalWatch").style.display = 'none';
    document.getElementById("CategoryWatch").style.display = 'none';
    document.getElementById("ForumWatch").style.display = '';
    //document.getElementById("ThreadWatch").style.display = 'none';
}
function showThreadWatch() {
    document.getElementById("WatchSelector3").checked = true;
    document.getElementById("GlobalWatch").style.display = 'none';
    document.getElementById("CategoryWatch").style.display = 'none';
    document.getElementById("ForumWatch").style.display = 'none';
    //document.getElementById("ThreadWatch").style.display = '';
}
</script>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="myprofile">[mvnforum.user.header.my_profile]</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="mywatch">[mvnforum.user.mywatch.title]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.addwatch.title]
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning">[mvnforum.user.addwatch.warning]</td>
  </tr>
</table>
<br/>

<%
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();
%>

<form action="addwatchprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.addwatch.prompt]</td>
  </tr>
  <tr class="trow1">
    <td width="30%" valign="top">[mvnforum.user.addwatch.watch_type]</td>
    <td>
      <input type="radio" name="WatchSelector" value="0" id="WatchSelector0" onClick="showGlobalWatch();" class="noborder"> [mvnforum.user.addwatch.global_watch]<br>
      <input type="radio" name="WatchSelector" value="1" id="WatchSelector1" onClick="showCategoryWatch();" class="noborder"> [mvnforum.user.addwatch.category_watch]<br>
      <input type="radio" name="WatchSelector" value="2" id="WatchSelector2" onClick="showForumWatch();" class="noborder"> [mvnforum.user.addwatch.forum_watch]<br>
      <!--
      <input type="radio" name="WatchSelector" value="3" id="WatchSelector3" onClick="showThreadWatch();" class="noborder"> [mvnforum.user.addwatch.thread_watch]<br>
      -->
    </td>
  </tr>
  <tr class="trow2" id="GlobalWatch" style="display: none;">
    <td colspan="2" align="center">[mvnforum.user.addwatch.global_watch_desc]</td>
  </tr>
  <tr class="trow2" id="CategoryWatch" style="display: none;">
    <td>[mvnforum.common.category]</td>
    <td>
      <select name="category">
        <option value="">[mvnforum.common.prompt.choose_category]</option>
      <%
      for (Iterator catIterator = catBeans.iterator(); catIterator.hasNext(); ) {
          CategoryBean categoryBean = (CategoryBean)catIterator.next();
          int catID = categoryBean.getCategoryID();
          int forumsInCurrentCat = forumCache.getNumberOfBeans(catID);
          if (forumsInCurrentCat == 0) continue;
          int forumCount = 0;
          for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
              ForumBean forumBean = (ForumBean)forumIter.next();
              if (forumBean.getCategoryID() != catID) continue;
              if (permission.canAddPoll(forumBean.getForumID()) && permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) {
                  forumCount ++;
              }
          }
          if (forumCount > 0) {
      %>
        <option value="<%=categoryBean.getCategoryID()%>">&nbsp;<%=MyUtil.filterCategoryName(categoryBean,onlineUser)%></option>
      <% }}//for %>
      </select>
    </td>
  </tr>
  <tr class="trow2" id="ForumWatch" style="display: none;">
    <td>[mvnforum.common.forum]</td>
    <td>
      <select name="forum">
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
        if (permission.canAddPoll(forumBean.getForumID()) && permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) {
            forumCount ++;
            if (forumCount == 1) { %>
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
  <tr class="trow2" id="ThreadWatch" style="display: none;">
    <td>[mvnforum.common.thread]</td>
    <td><input type="text" name="thread" value="<%=ParamUtil.getParameter(request, "thread")%>"></td>
  </tr>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="[mvnforum.user.addwatch.button.watch]" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>
<script language="JavaScript">
  showCategoryWatch();
</script>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
