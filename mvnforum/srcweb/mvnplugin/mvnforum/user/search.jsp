<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/search.jsp,v 1.7 2004/10/15 16:21:09 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.7 $
 - $Date: 2004/10/15 16:21:09 $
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
                 net.myvietnam.mvncore.util.ParamUtil,
                 com.mvnforum.MyUtil,
                 com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.db.*" %>
<%!
String getThreadStatusName(int threadStatus) {
  String result = null;
  switch (threadStatus) {
    case ThreadBean.THREAD_STATUS_DEFAULT:
      result = "[mvnforum.common.thread.status.normal]";
      break;
    case ThreadBean.THREAD_STATUS_DISABLED:
      result = "[mvnforum.common.thread.status.disabled]";
      break;
    case ThreadBean.THREAD_STATUS_LOCKED:
      result = "[mvnforum.common.thread.status.locked]";
      break;
    case ThreadBean.THREAD_STATUS_CLOSED:
      result = "[mvnforum.common.thread.status.closed]";
      break;
    case ThreadBean.THREAD_STATUS_ACCEPTED:
      result = "[mvnforum.common.thread.status.accepted]";
      break;
    case ThreadBean.THREAD_STATUS_DELETE:
      result = "[mvnforum.common.thread.status.delete]";
      break;
    default:
      //throw new AssertionException("Cannot find matching thread status.");
  }
  return result;
}
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.search.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>
<body leftmargin="0" topmargin="0">

<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm()) {
    if (document.changeform.searchArchive != null) {
        document.mvnform.searchArchive.value = document.changeform.searchArchive.checked;
    }
    document.mvnform.submitbutton.disabled=true;
    document.mvnform.submit();
  }
}

function ValidateForm() {
  if (ValidateFields() == false) return false;
  if (document.mvnform.key.value == '' && document.mvnform.member.value == '' && emptyFormFields(document.mvnform.FormFields) && document.mvnform.toDate.value == '' && document.mvnform.fromDate.value == '' && document.mvnform.threadID.value == '' && document.mvnform.threadStatus.value == '') {
     alert("\"[mvnforum.user.search.search_text]\" [mvnforum.common.js.prompt.fieldrequired]");
     return false;
  }
  if (!isValidDate(document.mvnform.fromDate, "[mvnforum.user.search.from_date]")) return false;
  if (!isValidDate(document.mvnform.toDate, "[mvnforum.user.search.to_date]")) return false;
  return true;
}

function ChangeForm(action) {
    document.changeform.action=action;
    document.changeform.submit();
}

function ValidateFields() {
  return true;
}

</script>

<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.search.title]
    </td>
  </tr>
</table>
<br/>
<%
int forumID = ParamUtil.getParameterInt(request, "forum",0);
%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
<form action="search" method="post" name="changeform">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.search.prompt]:</td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.user.search.in_category_forum]:</td>
    <td>
      <select name="forum"  onChange="javascript:ChangeForm(this.options[this.selectedIndex].value)">
        <option value="search?forum=0" <% if (forumID == 0) {%>selected<%}%>>[mvnforum.user.search.all_forums]</option>
<%
String formFields = "";
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();
String template = MyUtil.getFormTemplate(0);
if (forumID > 0) {template = MyUtil.getFormTemplate(forumCache.getBean(forumID).getForumForm());}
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
        <option value="search?forum=-<%=catID%>" <%if (forumBean.getCategoryID() == -forumID) {%>selected<%}%>><%=MyUtil.filterCategoryName(catBean,onlineUser)%></option>
        <option value="">---------------------------------</option>
            <%}%>
        <option value="search?forum=<%=forumBean.getForumID()%>" <%if (forumBean.getForumID() == forumID) {%>selected<%}%>>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
<%      } //if
    } // for forum
}// for category %>
        </select>&nbsp;&nbsp;
        <% if (forumID > 0 && permission.canModerateThread(forumID)){%>
        <input type="checkbox" name="searchArchive" value="1" class="noborder"> [mvnforum.user.search.archive]
        <%}%>
      </td>
  </tr>
 </form>
<form action="searchprocess" name="mvnform" method="post">
<input type="hidden" name="offset" value="0">
<input type="hidden" name="forum" value="<%=forumID%>">
<input type="hidden" name="searchArchive" value="0">
<input type="hidden" name="FormFields" value="<%=formFields%>">
<% if (MVNForumConfig.getEnableFormSearch() == true && forumID > 0) {
 session.setAttribute("threadModerator",new Boolean(permission.canModerateThread(forumID)));
 session.setAttribute("formFields",formFields);
 session.setAttribute("forumID",new Integer(forumID));

 session.setAttribute("mode","search");
 %>
  <jsp:include page="<%=template%>"/>
<%}%>
  <tr class="trow2">
    <td> [mvnforum.user.search.search_text]:</td>
    <td><input type="text" size="70" maxlenght="70" name="key" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.user.search.by_member]:</td>
    <td><input type="text" size="70" maxlenght="70" name="member"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.user.search.from_date]:</td>
    <td><input type="text" size="20" maxlenght="20" name="fromDate"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.user.search.to_date]:</td>
    <td><input type="text" size="20" maxlenght="20" name="toDate"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.user.search.thread_id]:</td>
    <td><input type="text" size="20" maxlenght="20" name="threadID"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.user.search.thread_status]:</td>
    <td>
      <select name="threadStatus" size="1">
      <option value="" selected> </option>
      <%for (int i = 0; i < 6; i++) {%>
        <option value="<%=i%>"><%=getThreadStatusName(i)%></option>
      <%}%>
      </select>
    </td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.user.search.result_per_page]:</td>
    <td>
      <select name="rows" size="1">
        <option value="10">10</option>
        <option value="20" selected>20</option>
        <option value="30">30</option>
        <option value="50">50</option>
        <option value="100">100</option>
      </select>
    </td>
  </tr>
<%if (currentLocale.equals("vi")) {/*vietnamese here*/%>
  <tr class="trow1">
    <td valign="top" nowrap>Ki&#7875;u g&#245; ti&#7871;ng Vi&#7879;t:</td>
    <td>
      <input type="radio" name="vnselector" value="TELEX" onClick="setTypingMode(1);" class="noborder"> Telex&nbsp;&nbsp;&nbsp;&nbsp;
      <input type="radio" name="vnselector" value="VNI" checked onClick="setTypingMode(2);" class="noborder"> VNI&nbsp;&nbsp;&nbsp;&nbsp;
      <input type="radio" name="vnselector" value="VIQR" onClick="setTypingMode(3);" class="noborder"> VIQR<br>
      <input type="radio" name="vnselector" value="NOVN" onClick="setTypingMode(0);" class="noborder"> Kh&#244;ng s&#7917; d&#7909;ng<br>
      <script language="JavaScript"> setTypingMode(2); </script>
    </td>
  </tr>
<%}// end if vietnamese%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="[mvnforum.user.search.search]" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="reset" value="[mvnforum.common.button.reset]" class="liteoption">
    </td>
  </tr>
</form>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
