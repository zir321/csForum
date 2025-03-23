<%@ page contentType="text/html;charset=utf-8" %>
<%@ page import="com.mvnforum.db.CategoryCache,
                 com.mvnforum.db.ForumCache,
                 java.util.Collection,
                 java.util.Iterator,
                 com.mvnforum.db.CategoryBean,
                 com.mvnforum.db.ForumBean,
                 com.mvnforum.MyUtil,
                 net.myvietnam.mvncore.util.ParamUtil,
                 com.mvnforum.auth.OnlineUser"%> <%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/navigation.jsp,v 1.2 2004/09/24 14:23:16 Ziska Exp $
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
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/md5.js"></script>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    pw2md5(document.submitform.MemberMatkhau, document.submitform.md5pw);
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}
function ValidateForm() {
  if (isBlank(document.submitform.MemberName, "[mvnforum.common.member.login_name]")) return false;
  if (isBlank(document.submitform.MemberMatkhau, "[mvnforum.common.member.password]")) return false;
  //Check Password's length
  if (document.submitform.MemberMatkhau.value.length < 3) {
    alert("[mvnforum.common.js.prompt.invalidlongpassword]");
    document.submitform.MemberMatkhau.focus();
    return false;
  }
  return true;
}
</script>
<table class="tborder" border="0" cellspacing="1" cellpadding="1" width="100%">
<%  int catcnt = 0;

    for (Iterator categoryIterator = categoryBeansL.iterator(); categoryIterator.hasNext(); ){
        CategoryBean categoryBean = (CategoryBean)categoryIterator.next();
        if (!onlineUser.isMember() && categoryBean.getParentCategoryID() != categoryParentID && categoryParentID != 0) continue;
        int forumCountInCurrentCategory = 0;
%>
<%        int iL = 0;
          for (Iterator forumIterator = forumBeansL.iterator(); forumIterator.hasNext(); ) {
            iL++;
            ForumBean forumBean = (ForumBean)forumIterator.next();
              if ((forumBean.getCategoryID() == categoryBean.getCategoryID()) && permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED)) {
                 forumCountInCurrentCategory++;
                if (forumCountInCurrentCategory == 1)
                {
                    catcnt ++;
                    if (catcnt == 1) { %>
                    <tr>
                    <%if (onlineUser.isMember()) { %>
                      <td height="30" align="center" class="theader"><a href="listforums" class="theader">[mvnforum.user.listforums.title]</a></td>
                    <%} else {
                      String catName = MyUtil.replaceForumName("[mvnforum.common.nav.index]");
                      if (categoryParentID >0) {
                        CategoryBean categoryParentBean = categoryCacheL.getBean(categoryParentID);
                        catName = MyUtil.filterCategoryName(categoryParentBean,onlineUser,categoryParentID);
                      }
                    %>
                      <td height="30" align="center" class="theader"><a href="index?categoryParentID=<%=categoryParentID%>" class="theader"><%=catName%></a></td>
                    <%}%>
                    </tr>
                    <%}%>
        <tr>
          <td align="left" class="tcat">
            <strong><%=MyUtil.filterCategoryName(categoryBean,onlineUser,categoryParentID)%></strong>
            <a onclick="showhide('forum<%=categoryBean.getCategoryID()%>');return false" href="javascript:void(0)">
            <img align="middle" border="0" height="13" width="14" src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/arrow-subnav-down.gif"></a>
          </td>
        </tr>
        <tr style="" id="forum<%=categoryBean.getCategoryID()%>">
          <td>
            <table cellpadding="2" cellspacing="0" border="0" width="100%">
<%
                }
%>
              <tr>
                <td align="left" <% if (forumID != forumBean.getForumID()) {%>class="trow<%=(iL%2)+1%>"<%} else {%>class="trow3"<%}%>><a href="listthreads?forum=<%=forumBean.getForumID()%>&categoryParentID=<%=categoryParentID%>"><%=MyUtil.filterForumName(forumBean,onlineUser)%></a></td>
              </tr>
             <%}
           }
           if (forumCountInCurrentCategory != 0)
           {
%>
            </table>
          </td>
        </tr>
<%}}%>
</table>      <!-- Browse Forum Category -->
<% if (catcnt > 0) {%>
<br/>
<%}%>
<%if (!onlineUser.isMember()) { %>
  <table class="tborder" border="0" cellspacing="1" cellpadding="0" width="100%">
  <tr>
    <td align="center" class="trow1"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/user<%=contextPath%>_login.jpg"></td>
  </tr>
  </table>
  <br/>
<%}%>

<%if (!onlineUser.isMember()) { %>
  <table class="tborder" border="0" cellspacing="1" cellpadding="4" width="100%">
  <tr>
    <td align="center" class="theader">
    [mvnforum.user.header.welcome] <%= ((memberName!=null) && (memberName.length()>0)) ? memberName : MVNForumConfig.getDefaultGuestName()%>
    </td>
  </tr>
  <%if (MVNForumConfig.getEnableLogin()) {%>
    <tr>
    <td class="trow1">
      <form action="loginprocess" method="post" name="submitform">
        <input type="hidden" name="FromLoginPage" value="true">
        <input type="hidden" name="md5pw" value="">
        [mvnforum.common.member.login_name]<br/>
        <input type="text" name="MemberName" size="15"><br/>
        [mvnforum.common.member.password]<br/>
        <input type="password" name="MemberMatkhau" size="15"><br/><br/>
        <input type="button" name="submitbutton" value="[mvnforum.user.login.button.login]" onclick="javascript:SubmitForm();" class="mainoption"><br/>
      </form>
      <a href="iforgotpasswords" class="command">[mvnforum.user.login.forgot_password]</a></span></div>
      <%--<a href="<%=contextPath%>/mvnplugin/mvnforum/docs/Disclaimer.PDF">[mvnforum.user.login.disclaimer]</a></span></div> --%>
    </td>
    </tr>
    <% } %>
  </table>
  <br/>
<%}%>