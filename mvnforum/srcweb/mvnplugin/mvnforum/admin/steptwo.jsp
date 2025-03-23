<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/steptwo.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
  <title><%=MyUtil.replaceForumName("csForum")%> - Config <%=MyUtil.replaceForumName("csForum")%> - step 2</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>

<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  var field,temp;
  if (isBlank(document.submitform.MemberName,"[mvnforum.common.member.login_name]")) return false;

  field=document.submitform.MemberMatkhau;
  temp=field.value
  if (isBlank(field, "[mvnforum.common.member.password]")) return false;

  field=document.submitform.MemberMatkhauConfirm;
  if (isBlank(field, "[mvnforum.common.member.password] ([mvnforum.common.retype])")) return false;

  return true;
}
</script>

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
    <a class="nav" href="configindex">Config <%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Config <%=MyUtil.replaceForumName("csForum")%> - Step 2
    </td>
  </tr>
</table>
<br/>

<form action="configsteptwoprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Configuration-Step 2- <%=MyUtil.replaceForumName("csForum")%> Interface Config</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_attachment_size</td>
    <td><input type="text" size="60" name="MaxAttachmentSize" value="<%=conf.getString("mvnforumconfig.max_attachment_size", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_favorite_thread</td>
    <td>
    <input type="text" size="60" name="MaxFavoriteThread" value="<%=conf.getString("mvnforumconfig.max_favorite_thread", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_edit_days</td>
    <td>
    <input type="text" size="60" name="MaxEditDays" value="<%=conf.getString("mvnforumconfig.max_edit_days", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_attach_days</td>
    <td>
    <input type="text" size="60" name="MaxAttachDays" value="<%=conf.getString("mvnforumconfig.max_attach_days", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_delete_days</td>
    <td>
    <input type="text" size="60" name="MaxDeleteDays" value="<%=conf.getString("mvnforumconfig.max_delete_days", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> rows_per_page</td>
    <td>
    <input type="text" size="60" name="RowsPerPage" value="<%=conf.getString("mvnforumconfig.rows_per_page", "")%>">
    </td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> RowsPerRSS</td>
    <td>
    <input type="text" size="60" name="RowsPerRSS" value="<%=conf.getString("mvnforumconfig.rows_per_rss", "")%>">
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> hot_topic_threshold</td>
    <td>
    <input type="text" size="60" name="HotTopicThreshold" value="<%=conf.getString("mvnforumconfig.hot_topic_threshold", "")%>">
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_posts_per_hour</td>
    <td>
    <input type="text" size="60" name="MaxPostsPerHour" value="<%=conf.getString("mvnforumconfig.max_posts_per_hour", "")%>">
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_members_per_hour</td>
    <td>
    <input type="text" size="60" name="MaxMembersPerHour" value="<%=conf.getString("mvnforumconfig.max_members_per_hour", "")%>">
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_backup_on_server</td>
    <td>
    <input type="text" size="60" name="EnableBackupOnServer" value="<%=conf.getString("mvnforumconfig.enable_backup_on_server", "")%>">
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> max_import_size</td>
    <td>
    <input type="text" size="60" name="MaxImportSize" value="<%=conf.getString("mvnforumconfig.max_import_size", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td colspan="2" align="center">
      <input type="submit" name="Submit" value="Update Configuration" class="mainoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
