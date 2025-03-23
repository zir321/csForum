<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/viewmember.jsp,v 1.2 2004/10/08 13:55:02 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.2 $
 - $Date: 2004/10/08 13:55:02 $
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
                 com.mvnforum.MyUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.viewmember.title]: <%=memberBean.getMemberName()%></title>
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
    [mvnforum.user.viewmember.title]: <font color="Red"><%=memberBean.getMemberName()%></font>
    </td>
  </tr>
</table>

<table width="95%" align="center">
<% if (MVNForumConfig.getEnableAvatar()) { %>
  <tr>
    <td align="center">
    <% if (memberBean.getMemberAvatar().length() > 0) { %>
    <img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="[mvnforum.common.member.avatar.has_avatar]" title="[mvnforum.common.member.avatar.has_avatar]">
    <% } else { %>
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images/user/no_picture.gif" border="0" alt="[mvnforum.common.member.avatar.no_avatar]" title="[mvnforum.common.member.avatar.no_avatar]">
    <% } %>
    </td>
  </tr>
<% } //enable avatar%>
  <tr>
    <td align="center">
    <a href="searchprocess?member=<%=memberBean.getMemberName()%>" class="command">[mvnforum.user.viewmember.link.find_all_posts]</a>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="theader">
    <td colspan="2" align="center">[mvnforum.user.viewmember.has_been_viewed] <font color="Aqua"><%=memberBean.getMemberViewCount()%></font> [mvnforum.user.viewmember.times] [mvnforum.user.viewmember.has_posted] <font color="Yellow"><%=memberBean.getMemberPostCount()%></font> [mvnforum.user.viewmember.messages]</td>
  </tr>
  <tr class="trow1">
    <td width="25%">[mvnforum.common.member.id]</td>
    <td>
    <b><%=memberBean.getMemberName()%></b>
    <%if ( memberBean.getMemberTitle().length()>0 ) {%>(<%=memberBean.getMemberTitle()%>)<%}%>
    <%if ( onlineUserManager.isUserOnline(memberBean.getMemberName()) ) {%><font color="#008000">([mvnforum.common.member.online])</font><%} else {%>([mvnforum.common.member.offline])<%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.first_name]</td>
    <td>
    <%
    if (memberBean.getMemberNameVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            [mvnforum.common.member.name.hidden_to_guest]
    <%  } else { %>
            <%=memberBean.getMemberFirstname()%>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <%=memberBean.getMemberFirstname()%>
    <%  } else {%>
        [mvnforum.common.member.name.dont_want_to_show]
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.last_name]</td>
    <td>
    <%
    if (memberBean.getMemberNameVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            [mvnforum.common.member.name.hidden_to_guest]
    <%  } else { %>
            <%=memberBean.getMemberLastname()%>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <%=memberBean.getMemberLastname()%>
    <%  } else {%>
        [mvnforum.common.member.name.dont_want_to_show]
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.email]</td>
    <td>
    <%
    if (memberBean.getMemberEmailVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            [mvnforum.common.member.email.hidden_to_guest]
    <%  } else { %>
            <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
    <%  } else {%>
        [mvnforum.common.member.email.dont_want_to_show]
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.gender]</td>
    <td>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]"> [mvnforum.common.member.male]
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="[mvnforum.common.member.female]" title="[mvnforum.common.member.female]"> [mvnforum.common.member.female]
      <%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.city]</td>
    <td><%=memberBean.getMemberCity()%></td>
  </tr>
  <%--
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
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.birthday]</td>
    <td><%=onlineUser.getGMTDateFormat(memberBean.getMemberBirthday(), false)%></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>[mvnforum.common.member.career]</td>
    <td><%=memberBean.getMemberCareer()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.homepage]</td>
    <td><a href="<%=memberBean.getMemberHomepage_http()%>"><%=memberBean.getMemberHomepage()%></a></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.cool_link] 1</td>
    <td><a href="<%=memberBean.getMemberCoolLink1_http()%>"><%=memberBean.getMemberCoolLink1()%></a></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.cool_link] 2</td>
    <td><a href="<%=memberBean.getMemberCoolLink2_http()%>"><%=memberBean.getMemberCoolLink2()%></a></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.yahoo]</td>
    <td><%if (memberBean.getMemberYahoo().length() > 0) {%><a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberYahoo()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.aol]</td>
    <td><%if (memberBean.getMemberAol().length() > 0) {%><a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberAol()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.icq]</td>
    <td><%if (memberBean.getMemberIcq().length() > 0) {%><a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberIcq()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.msn]</td>
    <td><%=memberBean.getMemberMsn()%></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.join_date]</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.last_login]</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%></td>
  </tr>
  --%>
</table>

<br/><br/>
<%@ include file="footer.jsp"%>
</body>
</html>
