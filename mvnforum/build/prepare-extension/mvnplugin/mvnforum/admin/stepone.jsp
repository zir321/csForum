<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/stepone.jsp,v 1.2 2004/09/24 11:13:33 Ziska Exp $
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
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Config <%=MyUtil.replaceForumName("csForum")%> - step 1</title>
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
    //log.error("NguyenHuuMai" + strPathName);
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
    Config <%=MyUtil.replaceForumName("csForum")%> - Step 1
    </td>
  </tr>
</table>
<br/>

<form action="configsteponeprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Configuration-Step 1-<%=MyUtil.replaceForumName("csForum")%> Config</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> mvnforum_home</td>
    <td><input type="text" size="60" name="MvnforumHome" value="<%=conf.getString("mvnforumconfig.mvnforum_home", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> webdav_workdir</td>
    <td><input type="text" size="60" name="WebdavWorkDir" value="<%=conf.getString("mvnforumconfig.mvnforum_home", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> webmaster_email</td>
    <td><input type="text" size="60" name="WebmasterEmail" value="<%=conf.getString("mvnforumconfig.webmaster_email", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> logo_url</td>
    <td><input type="text" size="60" name="LogoUrl" value="<%=conf.getString("mvnforumconfig.logo_url", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> supported_locales</td>
    <td><input type="text" size="60" name="SupportedLocales" value="<%=conf.getString("mvnforumconfig.supported_locales", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> default_locale_name</td>
    <td><input type="text" size="60" name="DefaultLocaleName" value="<%=conf.getString("mvnforumconfig.default_locale_name", "")%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> default_guest_name</td>
    <td><input type="text" size="60" name="DefaultGuestName" value="<%=conf.getString("mvnforumconfig.default_guest_name", "")%>"></td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> disable_passwordless_auth</td>
    <td>
    <select name="DisablePasswordlessAuth">
    <%
    String DisablePasswordlessAuth = conf.getString("mvnforumconfig.disable_passwordless_auth", "");
    String[] arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(DisablePasswordlessAuth)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>
  </tr>
  <tr class="trow2">
    <td>require_activation</td>
    <td>
    <select name="RequireActivation">
    <%
    String RequireActivation = conf.getString("mvnforumconfig.require_activation", "");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(RequireActivation)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>
  </tr>
  <tr class="trow1">
    <td>enable_login_info_in_cookie</td>
    <td>
    <select name="EnableLoginInfoInCookie">
    <%
    String EnableLoginInfoInCookie = conf.getString("mvnforumconfig.enable_login_info_in_cookie", "");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableLoginInfoInCookie)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>    
  </tr>
  <tr class="trow2">
    <td>enable_login_info_in_session</td>
    <td>
    <select name="EnableLoginInfoInSession">
    <%
    String EnableLoginInfoInSession = conf.getString("mvnforumconfig.enable_login_info_in_session", "");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableLoginInfoInSession)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>    
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_login_info_in_realm</td>
    <td>
    <select name="EnableLoginInfoInRealm">
    <%
    String EnableLoginInfoInRealm = conf.getString("mvnforumconfig.enable_login_info_in_realm");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableLoginInfoInRealm)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>     
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_login_info_in_customization</td>
    <td>
    <select name="EnableLoginInfoInCustomization">
    <%
    String EnableLoginInfoInCustomization = conf.getString("mvnforumconfig.enable_login_info_in_customization");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableLoginInfoInCustomization)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>    
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_new_member</td>
    <td>
    <select name="EnableNewMember">
    <%
    String EnableNewMember = conf.getString("mvnforumconfig.enable_new_member", "");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableNewMember)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    
    %>
    </select>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_new_post</td>
    <td>
    <select name="EnableNewPost">
    <%
    String EnableNewPost = conf.getString("mvnforumconfig.enable_new_post", "");
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableNewPost)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>    
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_rss</td>
    <td>
    <select name="EnableRss">
    <%
    String EnableRss = conf.getString("mvnforumconfig.enable_rss", "");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableRss)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>        
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_watch</td>
    <td>
    <select name="EnableWatch">
    <%
    String EnableWatch = conf.getString("mvnforumconfig.enable_watch");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableWatch)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>        
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_attachment</td>
    <td>
    <select name="EnableAttachment">
    <%
    String EnableAttachment = conf.getString("mvnforumconfig.enable_attachment");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableAttachment)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>  
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_avatar</td>
    <td>
    <select name="EnableAvatar">
    <%
    String EnableAvatar = conf.getString("mvnforumconfig.enable_avatar");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableAvatar)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>    
    </td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_emoticon</td>
    <td>
    <select name="EnableEmoticon">
    <%
    String EnableEmoticon = conf.getString("mvnforumconfig.enable_emoticon");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableEmoticon)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>      
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_moderation</td>
    <td>
    <select name="EnableModeration">
    <%
    String EnableModeration = conf.getString("mvnforumconfig.enable_moderation", "false");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableModeration)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%  
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>
    </td>
  </tr>

  <tr class="trow1">
    <td><span class="requiredfield">*</span> enable_password</td>
    <td>
    <select name="EnablePassword">
    <%
    String EnablePassword = conf.getString("mvnforumconfig.enable_password");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnablePassword)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>
    </td>
  </tr>

  <tr class="trow2">
    <td><span class="requiredfield">*</span> enable_formsearch</td>
    <td>
    <select name="EnableFormSearch">
    <%
    String EnableFormSearch = conf.getString("mvnforumconfig.enable_formsearch");
    //arr={"true","false"};
    for (int i=0; i < arr.length;i++){
      if (arr[i].equals(EnableFormSearch)){
    %>
      <option value=<%=arr[i]%> selected><%=arr[i]%></option>
    <%
      } else { %>
      <option value=<%=arr[i]%>><%=arr[i]%></option>
    <%
      }
    }
    %>
    </select>
    </td>
  </tr>

  <tr class="theader">
    <td colspan="2">Configuration-Step 1-Factory Config</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> member_implementation</td>
    <td>
    <input type="text" size="60" name="MemberImplementation" value="<%=conf.getString("mvnforumfactoryconfig.member_implementation", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> onlineuser_implementation</td>
    <td>
    <input type="text" size="60" name="onlineuser_implementation" value="<%=conf.getString("mvnforumfactoryconfig.onlineuser_implementation", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> authenticator_implementation</td>
    <td>
    <input type="text" size="60" name="authenticator_implementation" value="<%=conf.getString("mvnforumfactoryconfig.authenticator_implementation", "")%>">
    </td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> requestprocessor_implementation</td>
    <td>
    <input type="text" size="60" name="RequestprocessorImplementation" value="<%=conf.getString("mvnforumfactoryconfig.requestprocessor_implementation", "")%>">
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
