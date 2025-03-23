<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/editthreadstatus.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.db.*,
                 com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.MyUtil" %>

<%! 
String getThreadStatusName(int threadStatus) {
  String result = null;
  switch (threadStatus) {
    case ThreadBean.THREAD_STATUS_DEFAULT:
      result = "Normale";
      break;
    case ThreadBean.THREAD_STATUS_DISABLED:
      result = "Disabilitata";
      break;
    case ThreadBean.THREAD_STATUS_LOCKED:
      result = "Bloccata";
      break;
    case ThreadBean.THREAD_STATUS_CLOSED:
      result = "Chiusa";
      break;
    case ThreadBean.THREAD_STATUS_ACCEPTED:
      result = "Accepted";
      break;
    case ThreadBean.THREAD_STATUS_DELETE:
      result = "Delete reservation";
      break;
    default:
      //throw new AssertionException("Cannot find matching thread status.");
  }
  return result;
}
%>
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
  if (isBlank(document.submitform.MemberMatkhau, "Inserisci la password")) return false;
  if ( document.submitform.MemberMatkhau.value.length < 3 ) {
    alert("La password deve contenere almeno 3 caratteri.");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  <%}%>
  return true;
}
</script>
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Conferma Modifica Stato Discussione</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<%@ include file="header.jsp"%>
<br/>

<%
int numberOfPosts = ((Integer)request.getAttribute("NumberOfPosts")).intValue();
int numberOfPendingPosts = ((Integer)request.getAttribute("NumberOfPendingPosts")).intValue();
ThreadBean threadBean = (ThreadBean)request.getAttribute("ThreadBean");

ForumCache forumCache = ForumCache.getInstance();
int forumID = threadBean.getForumID();
String forumName = forumCache.getBean(forumID).getForumName();
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">Elenco dei forum</a>&nbsp;&raquo;&nbsp;
    Forum: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=forumName%></a>&nbsp;&raquo;&nbsp;
    Conferma Modifica Stato Discussione: <%=threadBean.getThreadTopic()%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td class="warning"><%if (MVNForumConfig.getEnablePassword()) {%>Stai per modificare lo stato della discussione. Sei sicuro di voler continuare? Controlla le informazioni riportate prima di procedere. Inserisci la tua password per procedere.<%}else{%>You are about to change this thread status. Are you sure If you want to change its status? Please review this thread information below before you change its status.<%}%></td>
  </tr>
</table>
<br/>
<form action="editthreadstatusprocess" method="post" name="submitform">
<input type="hidden" name="thread" value="<%=threadBean.getThreadID()%>">
<input type="hidden" name="md5pw" value="">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Controlla queste informazioni:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Titolo Discussione</td>
    <td class="messageTextBold"><%=threadBean.getThreadTopic()%></td>
  </tr>
  <tr class="trow2">
    <td valign="top">Discussione</td>
    <td><%=MyUtil.filter(threadBean.getThreadBody(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></td>
  </tr>
  <tr class="trow1">
    <td>Messaggi</td>
    <td class="messageTextBold"><%=numberOfPosts%></td>
  </tr>
  <tr class="trow2">
    <td>Messaggi Sospesi</td>
    <td class="messageTextBold"><%=numberOfPendingPosts%></td>
  </tr>
  <tr class="trow1">
    <td>Forum</td>
    <td class="messageTextBold"><%=forumName%></td>
  </tr>
  <tr class="trow2">
    <td>Stato corrente della discussione</td>
    <td class="messageTextBold"><%=getThreadStatusName(threadBean.getThreadStatus())%></td>
  </tr>
  <tr class="trow1">
    <td>Stato Discussione</td>
    <td>
      <select name="ThreadStatus" size="1">
      <%for (int i = 0; i < 6; i++) {
          if (threadBean.getThreadStatus() != i) {%>
        <option value="<%=i%>"><%=getThreadStatusName(i)%></option>
        <%}
        }%>
      </select>
    </td>
  </tr>
  <%if (MVNForumConfig.getEnablePassword()) {%>
  <tr class="trow2">
    <td>Inserisci la password</td>
    <td><input type="password" name="MemberMatkhau"></td>
  </tr>
  <%}%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input type="button" name="submitbutton" value="Si, voglio procedere" onclick="javascript:SubmitForm()" class="mainoption">
    <input type="reset" value="Annulla Operazione" onclick="javascript:history.back(1)" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
