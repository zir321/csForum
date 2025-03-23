<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/testsystem.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.MVNForumInfo,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.info.LibInfo" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Test System Configuration</title>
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
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="misctasks">Miscellaneous Tasks</a>&nbsp;&raquo;&nbsp;
    Test System Configuration
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    This page tests your system to make sure that it meets the requirements
    for <b><%=MVNForumInfo.getProductDesc()%></b> to run properly.
    </td>
  </tr>
</table>
<br/>

<%
    LibInfo libInfo = new LibInfo();
%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Library Infomation</td>
  </tr>
  <tr class="trow1">
    <td width="30%">Support JNDI</td>
    <td>
    <%if (libInfo.isSupportJNDI()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Java Sql Ext</td>
    <td>
    <%if (libInfo.isSupportJavaxSql()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Java Activation Framework</td>
    <td>
    <%if (libInfo.isSupportJAF()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Java Mail</td>
    <td>
    <%if (libInfo.isSupportMail()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Jakarta BeanUtils</td>
    <td>
    <%if (libInfo.isSupportBeanUtils()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Jakarta Common Logging</td>
    <td>
    <%if (libInfo.isSupportCommonLogging()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Jakarta Common Codec</td>
    <td>
    <%if (libInfo.isSupportCommonCodec()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Jakarta Common Collection</td>
    <td>
    <%if (libInfo.isSupportCommonCollection()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Jakarta Common Digester</td>
    <td>
    <%if (libInfo.isSupportCommonDigester()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Jakarta Common Lang</td>
    <td>
    <%if (libInfo.isSupportCommonLang()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Jakarta Regular Expression</td>
    <td>
    <%if (libInfo.isSupportJakartaRegExp()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Jakarta Lucene</td>
    <td>
    <%if (libInfo.isSupportLucene()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Support Dom4j</td>
    <td>
    <%if (libInfo.isSupportDom4j()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font><%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Support Image Processing</td>
    <td>
    <%if (libInfo.isSupportImageProcessing()){%><font color="#008000">Yes</font><%} else {%><font color="#FF0080">No</font> (More information at <a href="http://java.sun.com/products/java-media/2D/forDevelopers/java2dfaq.html#xvfb">Sun 2D FAQ</a> )<%}%>
    </td>
  </tr>
</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

