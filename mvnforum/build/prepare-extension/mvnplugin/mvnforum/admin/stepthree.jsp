<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/stepthree.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="java.util.Locale,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.util.FileUtil" %>
<%@ page import="net.myvietnam.mvncore.configuration.DOM4JConfiguration" %>
<%@ page import="java.io.File" %>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Config <%=MyUtil.replaceForumName("csForum")%> - step 3</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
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
  if (isBlank(document.submitform.UseDatasource,"Use Datasource")) return false;
  if (isBlank(document.submitform.DatabaseType,"Database Type")) return false;
  if (isBlank(document.submitform.DriverClassName,"Driver ClassName")) return false;
  if (isBlank(document.submitform.DatabaseUrl,"Database Url")) return false;
  if (isBlank(document.submitform.DatabaseUser,"Database User")) return false;
  if (isBlank(document.submitform.ContextPath,"Context Path")) return false;
  if (isBlank(document.submitform.ServerPath,"Server Path")) return false;

  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>
<%
    String strPathName = FileUtil.getServletClassesPath();
    //log.error("NguyenHuuMai" + strPathName);
    String configFilename = strPathName + "mvncore.xml";
    DOM4JConfiguration conf = new DOM4JConfiguration(new File(configFilename));
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="configindex">Config <%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Config <%=MyUtil.replaceForumName("csForum")%> - Step 3
    </td>
  </tr>
</table>
<br/>

<form action="configstepthreeprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Configuration-Step 3-Core configuration</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> use_datasource</td>
    <td><input type="text" size="60" name="UseDatasource" value="<%=conf.getString("dboptions.use_datasource", "ky vay")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> database_type</td>
    <td><input type="text" size="60" name="DatabaseType" value="<%=conf.getString("dboptions.database_type", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> driver_class_name</td>
    <td><input type="text" size="60" name="DriverClassName" value="<%=conf.getString("dboptions.driver_class_name", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> database_url</td>
    <td><input type="text" size="60" name="DatabaseUrl" value="<%=conf.getString("dboptions.database_url", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> database_user</td>
    <td><input type="text" size="60" name="DatabaseUser" value="<%=conf.getString("dboptions.database_user", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><font color="Red"></font>database_password</td>
    <td><input type="text" size="60" name="DatabasePassword" value="<%=conf.getString("dboptions.database_password", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> max_connection</td>
    <td><input type="text" size="60" name="MaxConnection" value="<%=conf.getString("dboptions.max_connection", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td>max_time_to_wait</td>
    <td><input type="text" size="60" name="MaxTimeToWait" value="<%=conf.getString("dboptions.max_time_to_wait", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td>minutes_between_refresh</td>
    <td><input type="text" size="60" name="MinutesBetweenRefresh" value="<%=conf.getString("dboptions.minutes_between_refresh", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td>datasource_name</td>
    <td><input type="text" size="60" name="DatasourceName" value="<%=conf.getString("dboptions.datasource_name", "")%>"></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> mail_server</td>
    <td><input type="text" size="60" name="MailServer" value="<%=conf.getString("mailoptions.mail_server", "")%>"></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> default_mail_from</td>
    <td><input type="text" size="60" name="DefaultMailFrom" value="<%=conf.getString("mailoptions.default_mail_from", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> username</td>
    <td><input type="text" size="60" name="UserName" value="<%=conf.getString("mailoptions.username", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> password</td>
    <td><input type="text" size="60" name="Password" value="<%=conf.getString("mailoptions.password", "")%>"></td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> port</td>
    <td><input type="text" size="60" name="Port" value="<%=conf.getString("mailoptions.port", "25")%>"></td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3-IP Options</td>
  </tr>

  <tr class="trow1">
    <td><font color="Red"></font>BlockedIP</td>
    <td>
    <input type="text" size="60" name="BlockedIP" value="<%=conf.getString("ipoptions.blocked_ip", "")%>">
    </td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 3-Param Options</td>
  </tr>
   <tr class="trow1">
    <td><span class="requiredfield">*</span> context_path</td>
    <td>
    <input type="text" size="60" name="ContextPath" value="<%=conf.getString("paramoptions.context_path", "25")%>">
    </td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> server_path</td>
    <td>
    <input type="text" size="60" name="ServerPath" value="<%=conf.getString("paramoptions.server_path", "25")%>">
    </td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3- Date options</td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> server_hour_offset</td>
    <td>
    <input type="text" size="60" name="ServerHourOffset" value="<%=conf.getString("dateoptions.server_hour_offset", "0")%>">
    </td>
  </tr>
  <tr class="theader">
    <td colspan="2">Configuration-Step 3- User Agent Options</td>
  </tr>

 <tr class="trow1">
  <td><span class="requiredfield">*</span> blocked_user_agent</td>
    <td>
    <input type="text" size="60" name="BlockedUserAgent" value="<%=conf.getString("useragentoptions.blocked_user_agent", "Teleport")%>">
    </td>
  </tr>

  <tr class="trow1">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Update Configuration" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>
<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
