<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/myprofile.jsp,v 1.3 2004/10/08 13:55:01 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.3 $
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
 - @author: Igor Manic   imanic@users.sourceforge.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConfig" %>
<%@ page import="com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.myprofile.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.myprofile.title]
    </td>
  </tr>
</table>
<br/>

<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>

<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="pagedesc">
<% if (MVNForumConfig.getEnableAvatar()) { %>
    <td width="150" align="center" valign="middle">
    <% if (memberBean.getMemberAvatar().length() > 0) { %>
    <img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="[mvnforum.user.myprofile.has_avatar]" title="[mvnforum.user.myprofile.has_avatar]">
    <% } else { %>
    <a class="command" href="changeavatar">
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images/user/no_picture.gif" border="0" alt="[mvnforum.user.myprofile.no_avatar]" title="[mvnforum.user.myprofile.no_avatar]">
    </a>
    <% } %>
    </td>
<% } //enable avatar%>
    <td valign="top" nowrap>
      <a class="command" href="editmember">[mvnforum.user.myprofile.link.edit_info]</a><br>
      <%--
      <a class="command" href="changeemail">[mvnforum.user.myprofile.link.edit_email]</a><br>
      --%>
      <a class="command" href="changepassword">[mvnforum.user.myprofile.link.edit_password]</a><br>
      <% if (MVNForumConfig.getEnableAvatar()) { %>
      <a class="command" href="changeavatar">[mvnforum.user.myprofile.link.edit_avatar]</a><br>
      <% } %>
      <a class="command" href="changesignature">[mvnforum.user.myprofile.link.edit_signature]</a>
    </td>
    <td width="50%" valign="top" nowrap>
      <a class="command" href="deletecookieprocess">[mvnforum.user.myprofile.link.delete_cookie]</a><br>
      <%--
      <% if (!permission.isActivated()) { %>
      <a class="command" href="sendactivationcode">[mvnforum.user.myprofile.link.activate]</a>
      ([mvnforum.user.myprofile.current_activation_status]:
      <%if (memberBean.getMemberActivateCode().length()>0 ) {%>
        <span style="color:blue">Pending</span>
      <%} else {%>
        <span style="color:red">Not Activated</span>
      <%}%>
      )<br>
      <% } %>
      --%>
      <% if (MVNForumConfig.getEnableWatch()) { %>
      <a class="command" href="mywatch">[mvnforum.user.myprofile.link.my_watch]</a><br>
      <% } %>
      <a class="command" href="myfavoritethread">[mvnforum.user.myprofile.link.my_favoritethread]</a><br>
      <a class="command" href="searchprocess?member=<%=memberBean.getMemberName()%>">[mvnforum.user.myprofile.link.find_all_posts]</a><br>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.myprofile.prompt]</td>
  </tr>
  <tr class="trow1">
    <td width="25%">[mvnforum.common.member.id]</td>
    <td><b><%=memberBean.getMemberName()%></b></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.first_name]</td>
    <td><%=memberBean.getMemberFirstname()%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.last_name]</td>
    <td><%=memberBean.getMemberLastname()%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.email]</td>
    <td><a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.show_email]</td>
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberEmailVisible()==1 ? "yes" : "no"%>.gif"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.name_visible]</td>
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberNameVisible()==1 ? "yes" : "no"%>.gif"></td>
  </tr>
 <tr class="trow2">
    <td>[mvnforum.common.member.posts_per_page]</td>
    <td><%=memberBean.getMemberPostsPerPage()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.address]</td>
    <td><%=memberBean.getMemberAddress()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>[mvnforum.common.member.city]</td>
    <td><%=memberBean.getMemberCity()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.state]</td>
    <td><%=memberBean.getMemberState()%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.country]</td>
    <td><%=memberBean.getMemberCountry()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>[mvnforum.common.member.phone]</td>
    <td><%=memberBean.getMemberPhone()%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.mobile]</td>
    <td><%=memberBean.getMemberMobile()%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.fax]</td>
    <td><%=memberBean.getMemberFax()%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.gender]</td>
    <td>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]"><% out.print(" [mvnforum.common.member.male]"); %>
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="[mvnforum.common.member.female]" title="[mvnforum.common.member.female]"><% out.print(" [mvnforum.common.member.female]"); %>
      <%}%>
    </td>
  </tr>
  <%--
  <tr class="trow1">
    <td>[mvnforum.common.member.birthday]</td>
    <td><%=onlineUser.getGMTDateFormat(memberBean.getMemberBirthday(), false)%></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>[mvnforum.common.member.career]</td>
    <td><%=memberBean.getMemberCareer()%></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>[mvnforum.common.member.homepage]</td>
    <td><a href="<%=memberBean.getMemberHomepage_http()%>"><%=memberBean.getMemberHomepage()%></a></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.cool_link] 1</td>
    <td><a href="<%=memberBean.getMemberCoolLink1_http()%>"><%=memberBean.getMemberCoolLink1()%></a></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.cool_link] 2</td>
    <td><a href="<%=memberBean.getMemberCoolLink2_http()%>"><%=memberBean.getMemberCoolLink2()%></a></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.yahoo]</td>
    <td><%if (memberBean.getMemberYahoo().length() > 0) {%><a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberYahoo()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.aol]</td>
    <td><%if (memberBean.getMemberAol().length() > 0) {%><a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberAol()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.icq]</td>
    <td><%if (memberBean.getMemberIcq().length() > 0) {%><a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberIcq()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.msn]</td>
    <td><%=memberBean.getMemberMsn()%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.join_date]</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.last_login]</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.last_profile_update]</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberModifiedDate())%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.post_count]</td>
    <td><%=memberBean.getMemberPostCount()%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.view_count]</td>
    <td><%=memberBean.getMemberViewCount()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>[mvnforum.common.member.signature]</td>
    <td><%=MyUtil.filter(memberBean.getMemberSignature(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%></td>
  </tr>
</table>
<%--
@todo: show these information
MemberOption, MemberStatus, MemberMessageCount, MemberMessageOption
MemberWarnCount, MemberVoteCount, MemberVoteTotalStars, MemberRewardPoints, MemberTitle
MemberTimeZone, MemberSkin, MemberLanguage,
MemberPhone, MemberMobile, MemberFax,
--%>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
