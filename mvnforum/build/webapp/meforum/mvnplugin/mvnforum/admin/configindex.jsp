<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/configindex.jsp,v 1.2 2004/09/24 11:13:33 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.2 $
 - $Date: 2004/09/24 11:13:33 $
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
<%@ page import="java.util.Locale,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.util.FileUtil" %>
<%@ page import="net.myvietnam.mvncore.configuration.DOM4JConfiguration" %>
<%@ page import="java.io.File" %>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Config <%=MyUtil.replaceForumName("csForum")%></title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>

<%@ include file="header.jsp"%>
<br/>
<%
    String strPathName = FileUtil.getServletClassesPath();
    String configFilename = strPathName + "mvnforum.xml";
    DOM4JConfiguration conf = new DOM4JConfiguration(new File(configFilename));
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    Config <%=MyUtil.replaceForumName("csForum")%>
    </td>
  </tr>
</table>
<br/>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Configuration-Step 1-mvnForum Core Configuration</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> mvnforum_home</td>
    <td><%=conf.getString("mvnforumconfig.mvnforum_home", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> webdav_workdir</td>
    <td><%=conf.getString("mvnforumconfig.webdav_workdir", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> webmaster_email</td>
    <td><%=conf.getString("mvnforumconfig.webmaster_email", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> logo_url</td>
    <td><%=conf.getString("mvnforumconfig.logo_url", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> supported_locales</td>
    <td><%=conf.getString("mvnforumconfig.supported_locales", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> default_locale_name</td>
    <td><%=conf.getString("mvnforumconfig.default_locale_name", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> default_guest_name</td>
    <td><%=conf.getString("mvnforumconfig.default_guest_name", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> disable_passwordless_auth</td>
    <td><%=conf.getString("mvnforumconfig.disable_passwordless_auth", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> require_activation</td>
    <td><%=conf.getString("mvnforumconfig.require_activation", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_login_info_in_cookie</td>
    <td><%=conf.getString("mvnforumconfig.enable_login_info_in_cookie", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_login_info_in_session</td>
    <td><%=conf.getString("mvnforumconfig.enable_login_info_in_session", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_login_info_in_realm</td>
    <td><%=conf.getString("mvnforumconfig.enable_login_info_in_realm", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_login_info_in_customization</td>
    <td><%=conf.getString("mvnforumconfig.enable_login_info_in_customization", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_new_member</td>
    <td><%=conf.getString("mvnforumconfig.enable_new_member", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_new_post</td>
    <td><%=conf.getString("mvnforumconfig.enable_new_post", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_rss</td>
    <td><%=conf.getString("mvnforumconfig.enable_rss", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_watch</td>
    <td><%=conf.getString("mvnforumconfig.enable_watch", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_attachment</td>
    <td><%=conf.getString("mvnforumconfig.enable_attachment", "")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_avatar</td>
    <td><%=conf.getString("mvnforumconfig.enable_avatar", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_emoticon</td>
    <td><%=conf.getString("mvnforumconfig.enable_emoticon", "")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_moderation</td>
    <td><%=conf.getString("mvnforumconfig.enable_moderation", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_password</td>
    <td><%=conf.getString("mvnforumconfig.enable_password", "")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_formsearch</td>
    <td><%=conf.getString("mvnforumconfig.enable_formsearch", "")%></td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 1-Factory Config</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> member_implementation</td>
    <td><%=conf.getString("mvnforumfactoryconfig.member_implementation", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> onlineuser_implementation</td>
    <td><%=conf.getString("mvnforumfactoryconfig.onlineuser_implementation", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> authenticator_implementation</td>
    <td><%=conf.getString("mvnforumfactoryconfig.authenticator_implementation", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> requestprocessor_implementation</td>
    <td><%=conf.getString("mvnforumfactoryconfig.requestprocessor_implementation", "")%></td>
  </tr>
  <tr class="trow2">
    <td colspan="2" align="center"><a href="configstepone" class="command"> Modify Step-1</a></td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 2- mvnForum Interface Config</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_attachment_size</td>
    <td><%=conf.getString("mvnforumconfig.max_attachment_size", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_favorite_thread</td>
    <td><%=conf.getString("mvnforumconfig.max_favorite_thread", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_edit_days</td>
    <td><%=conf.getString("mvnforumconfig.max_edit_days", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_attach_days</td>
    <td><%=conf.getString("mvnforumconfig.max_attach_days", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_delete_days</td>
    <td><%=conf.getString("mvnforumconfig.max_delete_days", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> rows_per_page</td>
    <td><%=conf.getString("mvnforumconfig.rows_per_page", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> RowsPerRSS</td>
    <td><%=conf.getString("mvnforumconfig.rows_per_rss", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> hot_topic_threshold</td>
    <td><%=conf.getString("mvnforumconfig.hot_topic_threshold", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_posts_per_hour</td>
    <td><%=conf.getString("mvnforumconfig.max_posts_per_hour", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_members_per_hour</td>
    <td><%=conf.getString("mvnforumconfig.max_members_per_hour", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_backup_on_server</td>
    <td><%=conf.getString("mvnforumconfig.enable_backup_on_server", "")%></td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_import_size</td>
    <td><%=conf.getString("mvnforumconfig.max_import_size", "")%></td>
  </tr>

  <tr class="trow2">
    <td colspan="2" align="center"><a href="configsteptwo" class="command"> Modify Step-2</a></td>
  </tr>

<%
  configFilename = strPathName + "mvncore.xml";
  conf = new DOM4JConfiguration(new File(configFilename));
%>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3-Database configuration</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> use_datasource</td>
    <td><%=conf.getString("dboptions.use_datasource", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> database_type</td>
    <td><%=conf.getString("dboptions.database_type", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> driver_class_name</td>
    <td><%=conf.getString("dboptions.driver_class_name", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> database_url</td>
    <td><%=conf.getString("dboptions.database_url", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> database_user</td>
    <td><%=conf.getString("dboptions.database_user", "")%></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> database_password</td>
    <td><%=conf.getString("dboptions.database_password", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_connection</td>
    <td><%=conf.getString("dboptions.max_connection", "")%></td>
  </tr>
  <tr class="trow2">
    <td>max_time_to_wait</td>
    <td><%=conf.getString("dboptions.max_time_to_wait", "")%></td>
  </tr>
  <tr class="trow1">
    <td>minutes_between_refresh</td>
    <td><%=conf.getString("dboptions.minutes_between_refresh", "")%></td>
  </tr>
  <tr class="trow2">
    <td>datasource_name</td>
    <td><%=conf.getString("dboptions.datasource_name", "")%></td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3-IP Options</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> blocked_ip</td>
    <td><%=conf.getString("mvnforumfactoryconfig.blocked_ip", "")%></td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 3-Mail Options</td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> mail_server</td>
    <td><%=conf.getString("mailoptions.mail_server", "localhost")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> default_mail_from</td>
    <td><%=conf.getString("mailoptions.default_mail_from", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> username</td>
    <td><%=conf.getString("mailoptions.username", "")%></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> password</td>
    <td><%=conf.getString("mailoptions.password", "")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> port</td>
    <td><%=conf.getString("mailoptions.port", "25")%></td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3-IP Options</td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> blocked_ip</td>
    <td><%=conf.getString("ipoptions.blocked_ip", "")%></td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 3-Param Options</td>
  </tr>
   <tr class="trow1">
    <td><span class="requiredfield">*</span> context_path</td>
    <td><%=conf.getString("paramoptions.context_path", "/mvnforum")%></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> server_path</td>
    <td><%=conf.getString("paramoptions.server_path", "")%></td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3- Date options</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> server_hour_offset</td>
    <td><%=conf.getString("dateoptions.server_hour_offset", "0")%></td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3- User Agent Options</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> blocked_user_agent</td>
    <td><%=conf.getString("useragentoptions.blocked_user_agent", "Teleport")%></td>
  </tr>
    <tr class="trow2">
    <td colspan="2" align="center"><a href="configstepthree" class="command"> Modify Step-3</a></td>
  </tr>

<form action="configbackupprocess" method="post" name="submitform">
  <tr class="trow2">
    <td colspan="2" align="center"><input type="submit" value="Backup Configuration File" class="mainoption"></td>
  </tr>
</form>

</table>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
