<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/moderatependingthreads.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
 - @author: Igor Manic   imanic@users.sourceforge.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="java.util.*" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.exception.AssertionException" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>
<%@ page import="com.mvnforum.MyUtil" %>

<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
Collection threadBeans  = (Collection)request.getAttribute("ThreadBeans");
Collection postBeans = (Collection)request.getAttribute("FirstPostBeans");
int totalThreads = ((Integer)request.getAttribute("TotalThreads")).intValue();
int memberPostsPerPage = onlineUser.getPostsPerPage();
%>

<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Moderate pending threads</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
  <link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script type="text/javascript">
function SubmitForm() {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
}
</script>
<%@ include file="header.jsp"%>
<br/>
<%
ForumCache forumCache = ForumCache.getInstance();
Collection forumBeans = forumCache.getBeans();

int forumID = ParamUtil.getParameterInt(request, "forum");
String forumName = forumCache.getBean(forumID).getForumName();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="modcp">Moderation Control Panel</a>&nbsp;&raquo;&nbsp;
    Форум: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    Moderate pending threads 
    </td>
  </tr>
</table>
<br/>

<%
String sort  = ParamUtil.getParameter(request, "sort");
String order = ParamUtil.getParameter(request, "order");
if (sort.length() == 0) sort = "ThreadLastPostDate";
if (order.length() == 0) order = "DESC";
%>
<table width="95%" align="center">
  <tr>
    <td nowrap class="messageText">
    <form action="moderatependingthreads">
      <input type="hidden" name="forum" value="<%=forumID%>">
      Поле сортировки:
      <select name="sort">
      <option value="ThreadTopic" <%if (sort.equals("ThreadTopic")) {%>selected<%}%>>Тема сообщения</option>
      <option value="ThreadLastPostDate" <%if (sort.equals("ThreadLastPostDate")) {%>selected<%}%>>Время последнего сообщения</option>
      <option value="ThreadCreationDate" <%if (sort.equals("ThreadCreationDate")) {%>selected<%}%>>Время первого сообщения</option>
      <option value="ThreadID" <%if (sort.equals("ThreadID")) {%>selected<%}%>>Thread ID</option>
      <option value="MemberName" <%if (sort.equals("MemberName")) {%>selected<%}%>>Автор</option>
      <option value="ThreadReplyCount" <%if (sort.equals("ThreadReplyCount")) {%>selected<%}%>>Количество ответов</option>
      <option value="ThreadViewCount" <%if (sort.equals("ThreadViewCount")) {%>selected<%}%>>Количество просмотров</option>
      </select>
      Порядок
      <select name="order">
      <option value="ASC" <%if (order.equals("ASC")) {%>selected<%}%>>По возрастанию</option>
      <option value="DESC" <%if (order.equals("DESC")) {%>selected<%}%>>По убыванию</option>
      </select>

      <input type="button" value="Перейти" onclick="disabled=true; submit();" class="liteoption">
    </form>
    </td>
  </tr>
</table>

<pg:pager
  url="moderatependingthreads"
  items="<%= totalThreads %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "Threads"; %>
<%-- keep track of preference --%>
<pg:param name="forum"/>

<table width="95%" align="center">
  <tr>
    <td valign="bottom">
      <span class="hightlight">Total pending threads in this forum: <%=totalThreads%></span>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

<form action="moderatependingthreadsprocess" method="post" name="submitform">
<input type="hidden" name="forum" value="<%=forumID%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="theader">
    <td width="155" align="center" nowrap>Автор</td>
    <td align="center">
    </td>
  </tr>
</table>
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
    if ((i%2) != 0) {
      color = "trow1";
    } else {
      color = "trow2";
    }
%>
<pg:item>
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="<%=color%>">
    <td width="155" rowspan="2" valign="top" nowrap>
      <%if ( (memberBean!=null) && (memberBean.getMemberID()!=0) && (memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_GUEST) ) {%>
        <%if (memberBean.getMemberGender()==1) {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="Муж." title="[mvnforum.common.member.male]">
        <%} else {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="Жен." title="[mvnforum.common.member.female]">
        <%}%>
        <a href="viewmember?memberid=<%=memberBean.getMemberID()%>" class="memberName"><%=memberBean.getMemberName()%></a>
        <br/>
        <%=(memberBean.getMemberTitle().length() > 0) ? memberBean.getMemberTitle() : MyUtil.getMemberTitle(memberBean.getMemberPostCount())%>
        <br/>
        <% if ((memberBean.getMemberAvatar().length() > 0) && MVNForumConfig.getEnableAvatar() ) { %>
        <div align="center"><img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="Member's Avatar" title="Member's Avatar"></div>
        <% } else { %>
        <p>
        <% } %>
        <br/>
        <%=memberBean.getMemberCountry()%><br/>
        Зарегистрирован: <b><%=onlineUser.getGMTDateFormat(memberBean.getMemberCreationDate())%></b><br/>
        Количество сообщений: <b><%=memberBean.getMemberPostCount()%></b><br/>
        Статус: <%if ( onlineUserManager.isUserOnline(memberBean.getMemberName()) ) {%><font color="#008000">Online</font><%} else {%>Offline<%}%>
      <%} else {%>
        <%-- @todo: replace alt string in next <img> --%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/nogender.gif" border="0" alt="Муж." title="[mvnforum.common.member.male]">
        <%if (memberBean==null) {%>
          <%=MVNForumConfig.getDefaultGuestName()%>
        <%} else {%>
          <span class="memberName"><%=memberBean.getMemberName()%></span>
          <br/>
          <%if (memberBean.getMemberTitle()!=null) {%><%=memberBean.getMemberTitle()%><%}%>
          <br/>
          <%if (memberBean.getMemberAvatar().length()>0) {%>
            <div align="center"><img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="Member's Avatar" title="Member's Avatar"></div>
          <%}%>
        <%}%>
      <%}%>
    </td>
    <td valign="top">
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td width="100%" valign="top" class="messageTextBold">
            <a href="editpost?post=<%=postBean.getPostID()%>&offset=<%=offset%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/edit.gif" border="0" alt="Редактировать текущее сообщение" title="[mvnforum.user.viewthread.link.edit_post]"></a>&nbsp;&nbsp;
            <%if (postBean.getPostIcon().length() > 0) {
                out.print(EnableEmotionFilter.filter(postBean.getPostIcon() + "&nbsp;&nbsp;", ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR));
            }%>
            <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
          </td>
        </tr>
      </table>
      <hr size="1" noshade>
      <%=MyUtil.filter(postBean.getPostBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser,postBean.getPostID())%>
      <%
      Collection attachBeans = postBean.getAttachmentBeans();
      if (attachBeans != null) {
        for (Iterator attachIter = attachBeans.iterator(); attachIter.hasNext(); ) {
            AttachmentBean attachBean = (AttachmentBean)attachIter.next(); %>
          ----------------------------------------<br/>
          <a class="command" href="deleteattachment?attach=<%=attachBean.getAttachID()%>">&#91;Удалить]</a>&nbsp;
          <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/attach.gif" border="0" alt="Attachment">
          <a class="command" href="getattachment?attach=<%=attachBean.getAttachID()%>"><%=attachBean.getAttachFilename()%></a>
          (<%=attachBean.getAttachFileSize()%> bytes)
          (Счетчик Загрузок: <%=attachBean.getAttachDownloadCount()%>)
          <%if (attachBean.getAttachDesc().length() > 0) {%>(<%=MyUtil.filter(attachBean.getAttachDesc(), false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, true/*URL*/,onlineUser)%>)<%}%><br/>
          <%if (attachBean.getAttachMimeType().startsWith("image/") && permission.canGetAttachment(forumID)) {%><img src="getattachment?attach=<%=attachBean.getAttachID()%>" alt="<%=attachBean.getAttachFilename()%>" title="<%=attachBean.getAttachFilename()%>" border="0"><%}%>
          <br/>
        <%
        }
      } %>
      <%if (memberBean!=null) {
          String signature = MyUtil.filter(memberBean.getMemberSignature(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser);
          if (signature.length() > 0) { %>
            ----------------------------------------<br/>
            <%=signature%>
          <%}
        }%>

      <%if(postBean.getPostEditCount() > 0) {%>
        ----------------------------------------<br/>
        &#91;Редактировано <%=postBean.getPostEditCount()%> [mvnforum.user.viewthread.times],
        последний раз исправлял(а) <a href="viewmember?member=<%=postBean.getLastEditMemberName()%>" class="memberName"><%=postBean.getLastEditMemberName()%></a> at <%=onlineUser.getGMTTimestampFormat(postBean.getPostLastEditDate())%>]
      <%}%>
    </td>
  </tr>
  <tr class="<%=color%>">
    <td>
      <table class="<%=color%>" width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td nowrap class="messageTextBold">Action:
            <input type="radio" name="modthreadaction_<%=postBean.getThreadID()%>" value="approve" class="noborder">Approve &nbsp;
            <input type="radio" name="modthreadaction_<%=postBean.getThreadID()%>" value="delete" class="noborder">Удалить &nbsp;
            <input type="radio" name="modthreadaction_<%=postBean.getThreadID()%>" value="ignore" checked="checked" class="noborder">Ignore &nbsp;
            <input type="radio" name="modthreadaction_<%=postBean.getThreadID()%>" value="accept" class="noborder">Accept &nbsp;
          </td>
          <td nowrap>
          &#91;<%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%>]
          <%if ( permission.canAdminSystem() ) {%>
            <%if(postBean.getPostEditCount() > 0) { /* has edited*/%>
              &#91;Первый: <font color="red"><%=postBean.getPostCreationIP()%></font> - Последний: <font color="red"><%=postBean.getPostLastEditIP()%></font>]
            <%} else {/* never been edited*/%>
              &#91;<font color="red"><%=postBean.getPostCreationIP()%></font>]
            <%}%>
          <%}%>
          </td>
          <td width="100%">
            <%if (memberBean!=null) {%>
              <%if (memberBean.getMemberYahoo().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a><%}%>
              <%if (memberBean.getMemberAol().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a><%}%>
              <%if (memberBean.getMemberIcq().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a><%}%>
              <%if ((memberBean.getMemberHomepage().length() > 0) && (memberBean.getMemberHomepage().equals("http://")==false)) {%>&nbsp;&nbsp;&nbsp;<a href="<%=memberBean.getMemberHomepage_http()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/www.gif" border="0" alt="<%=memberBean.getMemberHomepage()%>" title="<%=memberBean.getMemberHomepage()%>"></a><%}%>
              <%if (memberBean.getMemberEmailVisible() == 1) {%>
                &nbsp;&nbsp;&nbsp;<a href="mailto:<%=memberBean.getMemberEmail()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/email.gif" border="0" alt="<%=memberBean.getMemberEmail()%>" title="<%=memberBean.getMemberEmail()%>"></a>
              <%}
             }%>
          </td>
          <td nowrap>
            <a href="#"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/up.gif" border="0" alt="Перейти наверх" title="[mvnforum.user.viewthread.go_top]"></a>&nbsp;
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
</pg:item>
<% }//for %>

<% if (postBeans.size() == 0) { %>
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="trow1">
    <td align="center"><b>There are no pending threads in this forum</b></td>
  </tr>
</table>
<% } else { %>
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="trowfinal">
    <td align="center">
    <input name="submitbutton" type="button" class="mainoption" value="Moderate pending threads" onClick="javascript:SubmitForm();">
    <input type="reset" value="Сбросить" class="liteoption">
    </td>
  </tr>
</table>
<% } %>
</form>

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
