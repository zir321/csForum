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
  if (isBlank(document.submitform.destforum, "Destination forum")) return false;
  if (isBlank(document.submitform.MemberMatkhau, "Введите ваш пароль:")) return false;
  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("Your password is not allowed to be lesser than 3 characters.");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  <%}%>

  return true;
}
</script>
<html dir="ltr">

<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Confirm merge Post</title>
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">Список форумов</a>&nbsp;&raquo;&nbsp;
    Форум: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    Confirm merge Post: <%=threadBean.getThreadTopic()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning"><%if (MVNForumConfig.getEnablePassword()) {%>You are about to merge this post. Are you sure you want to merge it? Please review this post information below before you merge it. If you do want to merge this post, please enter your current password to confirm.<%}else{%>You are about to merge this post. Are you sure you want to merge it? Please review this post information below before you merge it.<%}%></td>
  </tr>
</table>
<br/>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
 <tr class="theader">
    <td colspan="2">Please review this post before you merge it:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Тема сообщения</td>
    <td><%=MyUtil.filterTopic(postBean,onlineUser)%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Текст сообщения</td>
    <td><%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID())%></td>
  </tr>
  <form action="mergepost" method="post" name="changeform">
  <tr class="trow1">
    <td>Destination forum</td>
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
    <td>Destination thread</td>
    <td>
      <select name="destthread">
        <option value="">Select a thread</option>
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
    <td>Введите ваш пароль:</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%}%>

  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="Yes, I want to merge this post" onclick="javascript:SubmitForm()" class="mainoption">
    <input type="reset" value="Нет, верните меня обратно" onclick="javascript:ViewThread(<%=threadID%>,<%=postID%>)" class="liteoption">
    </td>
  </tr>
</form>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
