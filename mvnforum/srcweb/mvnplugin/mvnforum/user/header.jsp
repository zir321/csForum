<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/header.jsp,v 1.4 2004/11/09 11:21:03 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.4 $
 - $Date: 2004/11/09 11:21:03 $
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
<%@ page pageEncoding="utf-8"%>
<%@ page import="com.mvnforum.MVNForumConfig,
                 com.mvnforum.MyUtil,
                 com.mvnforum.db.CategoryCache,
                 java.util.Collection,
                 java.util.Iterator,
                 com.mvnforum.db.CategoryBean,
                 com.mvnforum.db.ForumCache,
                 java.util.Locale,
                 net.myvietnam.mvncore.util.ParamUtil,
                 com.mvnforum.auth.OnlineUser" %>
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script type="text/javascript">
function SubmitFormSearch() {
  if (ValidateFormSearch() == true ) {
    document.submitformsearch.submitbutton.disabled=true;
    document.submitformsearch.submit();
  }
}

function ValidateFormSearch() {
  if (isBlank(document.submitformsearch.key, "[mvnforum.user.header.search]")) return false;
  return true;
}
</script>

<%
    String reqLocaleName = ParamUtil.getParameter(request,"localeName",false);
    if (reqLocaleName != null && !reqLocaleName.equals("")) {
        onlineUser.setLocale(MyUtil.getLocale(reqLocaleName));
        onlineUser.setLocaleName(reqLocaleName);
    }
    int categoryParentID = ParamUtil.getParameterInt(request, "categoryParentID",0);
    CategoryCache categoryCacheL = CategoryCache.getInstance();
    ForumCache forumCacheL = ForumCache.getInstance();
    Collection categoryBeansL = categoryCacheL.getBeans();
    Collection forumBeansL = forumCacheL.getBeans();
    boolean competitions = false;
    for (Iterator catIterL = categoryBeansL.iterator(); catIterL.hasNext(); ) {
        CategoryBean catBean = (CategoryBean)catIterL.next();
        int catID = catBean.getCategoryID();
        if (forumCacheL.getNumberOfCompetitions(catID,permission) > 0) {
            competitions = true;
            break;
        }
    }
%>
<!--
    if (!onlineUser.isMember() && categoryParentID == 0) {
      for (Iterator catIterL = categoryBeansL.iterator(); catIterL.hasNext(); ) {
        CategoryBean catBean = (CategoryBean)catIterL.next();
        int catID = catBean.getCategoryID();
        int forumsInCurrentCat = forumCacheL.getNumberOfBeans(catID);
        if (forumsInCurrentCat == 0 && catBean.getParentCategoryID() ==0) {
           categoryParentID = catID;
           break;
        }
      }// for category
    }
%-->

<table width="95%" border="0" cellspacing="1" cellpadding="0" align="center">
  <tr>                 
    <td height="60">
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td rowspan="2">
            <a href="<%=MVNForumConfig.getLogoUrl()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images<%=contextPath%>_logo.gif" border="0" alt="<%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%>" title="<%=MyUtil.replaceForumName("[mvnforum.common.forum.homepage]")%>"></a>
          </td>
          <%if (!onlineUser.isMember()) { %>
          <%Locale[] locales = MVNForumConfig.getSupportedLocales();
          for (int i = 0; i < locales.length; i++) {
              Locale locale = locales[i];
              String lang = locale.getLanguage() + "_" + locale.getCountry();
              String currentLang = onlineUser.getLocaleName();
              if ( currentLang.equals("")) currentLang = MVNForumConfig.getDefaultLocaleName();
              %>
              <td rowspan="2">
                &nbsp;&nbsp;<a href="index?categoryParentID=<%=categoryParentID%>&localeName=<%=lang%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/<%=lang%>.jpg" <%if (lang.equals(currentLang)){%>border="2"<% } else {%>border="0"<%}%>  alt="[mvnforum.common.member.language]" title="[mvnforum.common.member.language]"></a>
              </td>
          <% } %>
          <% } %>

          <td width="100%" height="25" align="right" valign="top" nowrap class="welcomeHeader">
            <%if (onlineUser.isMember()) {%>
              [mvnforum.user.header.welcome] <font color="#FF0000"><%=memberName%></font>
              <% if (onlineUser.getAuthenticationType() == OnlineUser.AUTHENTICATION_TYPE_COOKIE) { %>([mvnforum.user.header.we_remember_you])<% } %>
              &nbsp;|&nbsp;<a href="logout" class="welcomeHeader">[mvnforum.user.header.logout]</a>
            <%} else if ((memberName!=null) && (memberName.length()>0)) {%>
              [mvnforum.user.header.welcome] <%=memberName%>
              <%if (MVNForumConfig.getEnableLogin()) {%>
              &nbsp;&nbsp;|&nbsp;<a href="login" class="welcomeHeader">[mvnforum.user.header.login]</a>
              <% } %>
            <%} else {%>
              [mvnforum.user.header.welcome] <%=MVNForumConfig.getDefaultGuestName()%>
              <%if (MVNForumConfig.getEnableLogin()) {%>
              &nbsp;&nbsp;|&nbsp;<a href="login" class="welcomeHeader">[mvnforum.user.header.login]</a>
              <% } %>
            <%}%>
            &nbsp;&nbsp;
          </td>
        </tr>
        <tr>
          <td height="35" valign="top">
          <form action="searchprocess" name="submitformsearch">
            <table class="tborder" cellspacing="1" cellpadding="2" align="right">
              <tr class="topmenu">
                <td align="left" valign="top" nowrap>&nbsp;
                  <img src="<%=request.getContextPath()%>/mvnplugin/mvnforum/images/icon/search.gif" alt="[mvnforum.user.header.search]" title="[mvnforum.user.header.search]" hspace="0" vspace="0" border="0" align="bottom">
                  <input type="text" size="10" name="key">
                  <input type="button" name="submitbutton" value="[mvnforum.user.header.search]" onclick="javascript:SubmitFormSearch();" class="mainoption">&nbsp;
                </td>
              </tr>
            </table>
          </form>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>

<table class="tborder" width="95%" cellspacing="1" cellpadding="2" align="center">
  <tr class="topmenu">
    <td nowrap>&nbsp;
      <%if (onlineUser.isMember()) {%>
      <a href="index" class="topmenu">[mvnforum.user.header.index]</a>
      <%--
      <a href="listforums" class="topmenu">[mvnforum.user.header.all_forums]</a>&nbsp;|&nbsp;
      --%>
      &nbsp;|&nbsp;<a href="listrecentthreads" class="topmenu">[mvnforum.user.header.recent_threads]</a>
      &nbsp;|&nbsp;<a href="listrecenttasks" class="topmenu">[mvnforum.user.header.recent_tasks]</a>
      &nbsp;|&nbsp;<a href="listonlineusers" class="topmenu">[mvnforum.user.header.who_online]</a>
      &nbsp;|&nbsp;<a href="listmembers" class="topmenu">[mvnforum.user.header.user_list]</a>
      <%--
      <%if (MVNForumConfig.getEnableNewMember() && onlineUser.isGuest()) {%>
      <a href="registermember" class="topmenu">[mvnforum.user.header.new_user]</a>&nbsp;|&nbsp;
      <% } %>
      --%>
      &nbsp;|&nbsp;<a href="myprofile" class="topmenu">[mvnforum.user.header.my_profile]</a>
      &nbsp;|&nbsp;<a href="search" class="topmenu">[mvnforum.user.header.search]</a>
      &nbsp;|&nbsp;<a href="report" class="topmenu">[mvnforum.user.header.report]</a>
      <% if (competitions) {%>
      &nbsp;|&nbsp;<a href="competition" class="topmenu">[mvnforum.user.header.competition]</a>
      <%}%> 
      &nbsp;|&nbsp;<a href="helpuser" class="topmenu">[mvnforum.user.header.help]</a>


      <%if (MVNForumConfig.getEnableRSS() && permission.canAdminSystem()) {%>
      &nbsp;|&nbsp;<a href="rss" class="topmenu"><img src="<%=request.getContextPath()%>/mvnplugin/mvnforum/images/icon/xml.gif" alt="[mvnforum.common.global_rss]" title="[mvnforum.common.global_rss]" hspace="0" vspace="0" border="0" align="bottom"></a>
      <% } %>
      <%if (permission.canModerateThreadInAnyForum()) {%>
      &nbsp;|&nbsp;<a href="modcp" class="topmenu">[mvnforum.user.header.moderation]</a>
      <% } %>
    <% } %>
    <%if (!onlineUser.isMember()) {%>
       <a href="index" <%if (categoryParentID == 0) {%>class="selectedtopmenu"<%} else {%>class="topmenu"<%}%>>[mvnforum.user.header.index]</a>
       <% for (Iterator catIterL = categoryBeansL.iterator(); catIterL.hasNext(); ) {
          CategoryBean catBean = (CategoryBean)catIterL.next();
          int catID = catBean.getCategoryID();
          int forumsInCurrentCat = forumCacheL.getNumberOfBeans(catID);
          if (forumsInCurrentCat == 0 && catBean.getParentCategoryID() ==0) {
              for (Iterator catIterH = categoryBeansL.iterator(); catIterH.hasNext(); ) {
                  CategoryBean catBeanH = (CategoryBean)catIterH.next();
                  int catIDH = catBeanH.getCategoryID();
                  if (catBeanH.getParentCategoryID() == catID && forumCacheL.getNumberOfBeans(catIDH,permission) > 0) {%>
                  &nbsp;|&nbsp;<a href="index?categoryParentID=<%=catID%>" <%if (categoryParentID == catID) {%>class="selectedtopmenu"<%} else {%>class="topmenu"<%}%>><%=MyUtil.filterCategoryName(catBean,onlineUser)%></a>
                  <%break;}%>
               <%}%>
          <%}%>
       <%}// for category %>
       <% if (competitions) {%>
       &nbsp;|&nbsp;<a href="competition?categoryParentID=-1" <%if (categoryParentID == -1) {%>class="selectedtopmenu"<%} else {%>class="topmenu"<%}%>>[mvnforum.user.header.competition]</a>
       <%}%>
    <% } %>

    </td>
  </tr>
</table>
<%@ include file="ad.jsp"%>
<%@ include file="news.jsp"%>
