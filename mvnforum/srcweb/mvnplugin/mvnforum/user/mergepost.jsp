<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/mergepost.jsp,v 1.4 2004/10/08 13:55:01 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.4 $
 - $Date: 2004/10/08 13:55:01 $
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
                 com.mvnforum.auth.MVNForumPermission,
                 net.myvietnam.mvncore.util.ParamUtil" %>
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
function ChangeForm(action) {
    document.changeform.action=action;
    document.changeform.submit();
}
function ViewThread(threadID,postID) {
    document.location.href = "viewthread?thread=" +threadID + "#" + postID;
}


function ValidateForm() {
  <%if (MVNForumConfig.getEnablePassword()) {%>
  if (isBlank(document.submitform.destforum, "[mvnforum.user.mergepost.destinationforum]")) return false;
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
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.mergepost.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<%@ include file="header.jsp"%>
<br/>

<%
int forumDestID = ParamUtil.getParameterInt(request, "forum",0);
int postID = ParamUtil.getParameterInt(request, "parent",0);
int threadID = ParamUtil.getParameterInt(request, "thread",0);
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();

ThreadBean threadBean = (ThreadBean)request.getAttribute("ThreadBean");
PostBean postBean = (PostBean)request.getAttribute("PostBean");
Collection threadBeans = (Collection) request.getAttribute("ThreadBeans");

int forumID = threadBean.getForumID();
String forumName = forumCache.getBean(forumID).getForumName();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.common.forum]: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.mergepost.title]: <%=threadBean.getThreadTopic()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning"><%if (MVNForumConfig.getEnablePassword()) {%>[mvnforum.user.mergepost.guide]<%}else{%>[mvnforum.user.mergepost.guide_nopassword]<%}%></td>
  </tr>
</table>
<br/>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
 <tr class="theader">
    <td colspan="2">[mvnforum.user.mergepost.prompt]</td>
  </tr>
  <tr class="trow1">
    <td width="25%">[mvnforum.common.post.topic]</td>
    <td><%=MyUtil.filterTopic(postBean,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">[mvnforum.common.post.body]</td>
    <td><%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID())%></td>
  </tr>
  <form action="mergepost" method="post" name="changeform">
  <tr class="trow1">
    <td>[mvnforum.user.mergepost.destinationforum]</td>
    <td>
        <select name="forum" onChange="javascript:ChangeForm(this.options[this.selectedIndex].value)">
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
                <option value=""><%=MyUtil.filterCategoryName(catBean,onlineUser)%></option>
                <option value="">---------------------------------</option>
                    <%}%>
                <option value="mergepost?forum=<%=forumBean.getForumID()%>&parent=<%=postID%>&thread=<%=threadID%>" <%if (forumBean.getForumID() == forumDestID) {%>selected<%}%>>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
        <%      } //if
            } // for forum
        }// for category %>
      </select>
    </td>
  </tr>
  </form>

<form action="mergepostprocess" method="post" name="submitform">
<input type="hidden" name="parent" value="<%=postID%>">
<input type="hidden" name="thread" value="<%=threadID%>">
<input type="hidden" name="md5pw" value="">
  <tr class="trow2">
    <td>[mvnforum.user.mergepost.destinationthread]</td>
    <td>
      <select name="destthread">
        <option value="">[mvnforum.common.prompt.choose_thread]</option>
<%

        for (Iterator iter = threadBeans.iterator(); iter.hasNext();) {
           ThreadBean threadDestBean = (ThreadBean) iter.next();
%>
       <option value="<%=threadDestBean.getThreadID()%>"><%=threadDestBean.getThreadID()%>:&nbsp;<%=threadDestBean.getThreadTopic()%></option>
<%     } // for forum
%>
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
    <input type="button" name="submitbutton" value="[mvnforum.user.mergepost.button.merge_post]" onclick="javascript:SubmitForm()" class="mainoption">
    <input type="reset" value="[mvnforum.common.button.go_back]" onclick="javascript:ViewThread(<%=threadID%>,<%=postID%>)" class="liteoption">
    </td>
  </tr>
</form>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
