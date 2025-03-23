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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Mitgliedsprofil anzeigen: <%=memberBean.getMemberName()%></title>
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
    Mitgliedsprofil anzeigen: <font color="Red"><%=memberBean.getMemberName()%></font>
    </td>
  </tr>
</table>

<table width="95%" align="center">
<% if (MVNForumConfig.getEnableAvatar()) { %>
  <tr>
    <td align="center">
    <% if (memberBean.getMemberAvatar().length() > 0) { %>
    <img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="Avatar des Mitglieds" title="Avatar des Mitglieds">
    <% } else { %>
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images/user/no_picture.gif" border="0" alt="Dieses Mitglied hat keinen Avatar gewählt" title="Dieses Mitglied hat keinen Avatar gewählt">
    <% } %>
    </td>
  </tr>
<% } //enable avatar%>
  <tr>
    <td align="center">
    <a href="searchprocess?member=<%=memberBean.getMemberName()%>" class="command">Alle Beiträge dieses Mitglieds suchen</a>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="theader">
    <td colspan="2" align="center">Das Profil dieses Mitglieds wurde <font color="Aqua"><%=memberBean.getMemberViewCount()%></font> mal angezeigt und hat <font color="Yellow"><%=memberBean.getMemberPostCount()%></font> Nachricht(en) abgesandt</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Benutzername</td>
    <td>
    <b><%=memberBean.getMemberName()%></b>
    <%if ( memberBean.getMemberTitle().length()>0 ) {%>(<%=memberBean.getMemberTitle()%>)<%}%>
    <%if ( onlineUserManager.isUserOnline(memberBean.getMemberName()) ) {%><font color="#008000">(Online)</font><%} else {%>(Offline)<%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Vorname</td>
    <td>
    <%
    if (memberBean.getMemberNameVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            Für Gäste verborgen
    <%  } else { %>
            <%=memberBean.getMemberFirstname()%>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <%=memberBean.getMemberFirstname()%>
    <%  } else {%>
        Soll nicht angezeigt werden
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow1">
    <td>Nachname</td>
    <td>
    <%
    if (memberBean.getMemberNameVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            Für Gäste verborgen
    <%  } else { %>
            <%=memberBean.getMemberLastname()%>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <%=memberBean.getMemberLastname()%>
    <%  } else {%>
        Soll nicht angezeigt werden
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow2">
    <td>E-Mail</td>
    <td>
    <%
    if (memberBean.getMemberEmailVisible() == 1) {
        if ( onlineUser.isGuest() ) {%>
            Für Gäste verborgen
    <%  } else { %>
            <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
    <%  }// else
    } else {
        if (permission.canAdminSystem()) {
    %>
        <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
    <%  } else {%>
        Soll nicht angezeigt werden
    <%  }
    }
    %>
    </td>
  </tr>
  <tr class="trow1">
    <td>Geschlecht</td>
    <td>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="Männlich" title="Männlich"> [mvnforum.common.member.male]
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="Weiblich" title="Weiblich"> Weiblich
      <%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Standort</td>
    <td><%=memberBean.getMemberCity()%></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>Land</td>
    <td><%=memberBean.getMemberCountry()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Telefon</td>
    <td><%=memberBean.getMemberPhone()%></td>
  </tr>
  <tr class="trow2">
    <td>Mobiltelefon</td>
    <td><%=memberBean.getMemberMobile()%></td>
  </tr>
  <tr class="trow1">
    <td>Fax</td>
    <td><%=memberBean.getMemberFax()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Geburtstag</td>
    <td><%=onlineUser.getGMTDateFormat(memberBean.getMemberBirthday(), false)%></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>Position</td>
    <td><%=memberBean.getMemberCareer()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Home Page</td>
    <td><a href="<%=memberBean.getMemberHomepage_http()%>"><%=memberBean.getMemberHomepage()%></a></td>
  </tr>
  <tr class="trow1">
    <td>Cool Link 1</td>
    <td><a href="<%=memberBean.getMemberCoolLink1_http()%>"><%=memberBean.getMemberCoolLink1()%></a></td>
  </tr>
  <tr class="trow2">
    <td>Cool Link 2</td>
    <td><a href="<%=memberBean.getMemberCoolLink2_http()%>"><%=memberBean.getMemberCoolLink2()%></a></td>
  </tr>
  <tr class="trow1">
    <td>Yahoo ID</td>
    <td><%if (memberBean.getMemberYahoo().length() > 0) {%><a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberYahoo()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>AOL ID</td>
    <td><%if (memberBean.getMemberAol().length() > 0) {%><a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberAol()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>ICQ ID</td>
    <td><%if (memberBean.getMemberIcq().length() > 0) {%><a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberIcq()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>MSN ID</td>
    <td><%=memberBean.getMemberMsn()%></td>
  </tr>
  <tr class="trow1">
    <td>Anmeldungsdatum</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%></td>
  </tr>
  <tr class="trow2">
    <td>Letzte Anmeldung</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%></td>
  </tr>
  --%>
</table>

<br/><br/>
<%@ include file="footer.jsp"%>
</body>
</html>
