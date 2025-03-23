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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Мой профиль</title>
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Мой профиль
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
    <img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="My current avatar" title="My current avatar">
    <% } else { %>
    <a class="command" href="changeavatar">
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images/user/no_picture.gif" border="0" alt="You have not chosen any avatar. Click here to choose one." title="You have not chosen any avatar. Click here to choose one.">
    </a>
    <% } %>
    </td>
<% } //enable avatar%>
    <td valign="top" nowrap>
      <a class="command" href="editmember">Изменить мои данные</a><br>
      <%--
      <a class="command" href="changeemail">Изменить мой email</a><br>
      --%>
      <a class="command" href="changepassword">Изменить мой пароль</a><br>
      <% if (MVNForumConfig.getEnableAvatar()) { %>
      <a class="command" href="changeavatar">Изменить мою аватару</a><br>
      <% } %>
      <a class="command" href="changesignature">Изменить мою подпись</a>
    </td>
    <td width="50%" valign="top" nowrap>
      <a class="command" href="deletecookieprocess">Удалить Cookie</a><br>
      <%--
      <% if (!permission.isActivated()) { %>
      <a class="command" href="sendactivationcode">Активировать мою учетную запись</a>
      (Current Activation Status:
      <%if (memberBean.getMemberActivateCode().length()>0 ) {%>
        <span style="color:blue">Pending</span>
      <%} else {%>
        <span style="color:red">Not Activated</span>
      <%}%>
      )<br>
      <% } %>
      --%>
      <% if (MVNForumConfig.getEnableWatch()) { %>
      <a class="command" href="mywatch">Наблюдатель</a><br>
      <% } %>
      <a class="command" href="myfavoritethread">Мои Избранные темы</a><br>
      <a class="command" href="searchprocess?member=<%=memberBean.getMemberName()%>">Найти все мои сообщения</a><br>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="theader">
    <td colspan="2">Моя текущая информация:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">ID пользователя</td>
    <td><b><%=memberBean.getMemberName()%></b></td>
  </tr>
  <tr class="trow2">
    <td>Имя</td>
    <td><%=memberBean.getMemberFirstname()%></td>
  </tr>
  <tr class="trow1">
    <td>Фамилия</td>
    <td><%=memberBean.getMemberLastname()%></td>
  </tr>
  <tr class="trow2">
    <td>Email</td>
    <td><a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a></td>
  </tr>
  <tr class="trow1">
    <td>Показывать email</td>
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberEmailVisible()==1 ? "yes" : "no"%>.gif"></td>
  </tr>
  <tr class="trow2">
    <td>Показывать имя</td>
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberNameVisible()==1 ? "yes" : "no"%>.gif"></td>
  </tr>
 <tr class="trow2">
    <td>Кол-во сообщений на страницу</td>
    <td><%=memberBean.getMemberPostsPerPage()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Адрес</td>
    <td><%=memberBean.getMemberAddress()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Город</td>
    <td><%=memberBean.getMemberCity()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Область</td>
    <td><%=memberBean.getMemberState()%></td>
  </tr>
  <tr class="trow1">
    <td>Страна</td>
    <td><%=memberBean.getMemberCountry()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Телефон</td>
    <td><%=memberBean.getMemberPhone()%></td>
  </tr>
  <tr class="trow2">
    <td>Моб. телефон</td>
    <td><%=memberBean.getMemberMobile()%></td>
  </tr>
  <tr class="trow1">
    <td>Факс</td>
    <td><%=memberBean.getMemberFax()%></td>
  </tr>
  <tr class="trow2">
    <td>Пол</td>
    <td>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="Муж." title="[mvnforum.common.member.male]"><% out.print(" Муж."); %>
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="Жен." title="[mvnforum.common.member.female]"><% out.print(" Жен."); %>
      <%}%>
    </td>
  </tr>
  <%--
  <tr class="trow1">
    <td>Дата рождения</td>
    <td><%=onlineUser.getGMTDateFormat(memberBean.getMemberBirthday(), false)%></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>Профессия</td>
    <td><%=memberBean.getMemberCareer()%></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>Домашняя страница</td>
    <td><a href="<%=memberBean.getMemberHomepage_http()%>"><%=memberBean.getMemberHomepage()%></a></td>
  </tr>
  <tr class="trow2">
    <td>Своя ссылка 1</td>
    <td><a href="<%=memberBean.getMemberCoolLink1_http()%>"><%=memberBean.getMemberCoolLink1()%></a></td>
  </tr>
  <tr class="trow1">
    <td>Своя ссылка 2</td>
    <td><a href="<%=memberBean.getMemberCoolLink2_http()%>"><%=memberBean.getMemberCoolLink2()%></a></td>
  </tr>
  <tr class="trow2">
    <td>Yahoo ID</td>
    <td><%if (memberBean.getMemberYahoo().length() > 0) {%><a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberYahoo()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>AOL ID</td>
    <td><%if (memberBean.getMemberAol().length() > 0) {%><a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberAol()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>ICQ ID</td>
    <td><%if (memberBean.getMemberIcq().length() > 0) {%><a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberIcq()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>MSN ID</td>
    <td><%=memberBean.getMemberMsn()%></td>
  </tr>
  <tr class="trow2">
    <td>Время регистрации</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%></td>
  </tr>
  <tr class="trow1">
    <td>Время последнего входа</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%></td>
  </tr>
  <tr class="trow2">
    <td>Последнее изменеие профиля</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberModifiedDate())%></td>
  </tr>
  <tr class="trow1">
    <td>Количество сообщений</td>
    <td><%=memberBean.getMemberPostCount()%></td>
  </tr>
  <tr class="trow2">
    <td>Количество просмотров</td>
    <td><%=memberBean.getMemberViewCount()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Подпись</td>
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
