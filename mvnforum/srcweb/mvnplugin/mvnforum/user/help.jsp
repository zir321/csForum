<%@ page import="com.mvnforum.MyUtil"%>
 <%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/help.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.help.title]</title>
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
    [mvnforum.user.help.title]
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td align="center" colspan="2">Online Documentation</td>
  </tr>
  <tr class="trow1">
    <td colspan="2">
      If you are either getting a first glance at <a href="http://www.mvnForum.com">www.mvnForum.com</a> web site
      or trying to figure out how to add a great new feature to the existing architecture,
      this is the place to come to figure out how to do what you need to.
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td  width="100%">
      <a class="nav" href="helpintro">Introduction to mvnForum</a> -
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td  width="100%">
      <a class="nav" href="helpinstall">Installation Help</a> - Help on installing mvnForum
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td  width="100%">
      <a class="nav" href="helpuser">User's Guide</a>
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td  width="100%">
      <a class="nav" href="helpadmin">Admin's Guide</a> - Help for administering mvnForum.  Setting up groups, users, and forums
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td  width="100%">
      <a class="nav" href="helpdeveloper">Developer's Guide</a> - Help for developers who want to understand or extend mvnForum
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td align="center" colspan="2">Frequently Asked Questions (FAQ)</td>
  </tr>
  <tr class="trow1">
    <td colspan="2">
      If by some strange twist of fate the online documentation cannot guide you to your answer,
      check the carefully compiled list of frequently asked questions (FAQ) to see if someone has come
      before you with the same question.  The answers to the questions (and the very questions themselves)
      were gathered from the forum posts at <a href="http://www.mvnForum.com"><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%>.com web site</a>
      and other similar resources.
    </td>
  </tr>
  <tr class="trow2">
    <td width="40px">
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif">
    </td>
    <td width="100%">
      <a class="nav" href="faq">Frequently Asked Questions</a>
    </td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
