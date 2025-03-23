<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/addmember.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page import="com.mvnforum.MVNForumConfig" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.addmember.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
  <% if (MVNForumConfig.getRequireActivation()) {%>
    alert("[mvnforum.user.addmember.javascript_prompt]");
  <% } %>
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
  //Check Password's length
  if (temp.length < 3) {
    alert("[mvnforum.common.js.prompt.invalidlongpassword]");
    field.focus();
    return false;
  }

  field=document.submitform.MemberMatkhauConfirm;
  if (isBlank(field, "[mvnforum.common.member.password] ([mvnforum.common.retype])")) return false;

  if (temp!=field.value){
    alert("[mvnforum.common.member.password] [mvnforum.common.js.prompt.notmatch]"); return false;
  }

  field=document.submitform.MemberEmail;
  temp=field.value
  if (isBlank(field, "[mvnforum.common.member.email]")) return false;
  if (!isEmail(field, "[mvnforum.common.member.email]")) return false;

  field=document.submitform.MemberEmailConfirm;
  if (isBlank(field, "[mvnforum.common.member.email] ([mvnforum.common.retype])")) return false;
  if (!isEmail(field, "[mvnforum.common.member.email]")) return false;

  if (temp!=field.value){
    alert("[mvnforum.common.member.email] [mvnforum.common.js.prompt.notmatch]"); return false;
  }

  if (isBlank(document.submitform.MemberFirstname, "[mvnforum.common.member.first_name]")) return false;

  if (isBlank(document.submitform.MemberLastname, "[mvnforum.common.member.last_name]")) return false;

  if (document.submitform.MemberGender.value == "-1") {
    alert("[mvnforum.common.member.gender] [mvnforum.common.js.prompt.fieldrequired]"); return false;
  }

  if (document.submitform.day.value=="") {
    alert("[mvnforum.common.member.birthday] [mvnforum.common.js.prompt.fieldrequired]"); return false;
  }

  if (document.submitform.month.value=="") {
    alert("[mvnforum.common.member.birthday] [mvnforum.common.js.prompt.fieldrequired]"); return false;
  }

  if (document.submitform.year.value=="") {
    alert("[mvnforum.common.member.birthday] [mvnforum.common.js.prompt.fieldrequired]"); return false;
  }

<%if (MVNForumConfig.getEnableCaptcha()) {%>
  if (isBlank(document.submitform.CaptchaResponse, "[mvnforum.common.captcha.response]")) return false;
<%}// end if captcha%>
  
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.addmember.title]
    </td>
  </tr>
</table>
<br/>

<form action="registermemberprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.addmember.prompt]</td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.login_name]</td>
    <td><input type="text" size="60" name="MemberName"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.password]</td>
    <td><input type="password" size="60" name="MemberMatkhau"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.password] ([mvnforum.common.retype])</td>
    <td><input type="password" size="60" name="MemberMatkhauConfirm"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.email]</td>
    <td>
      <input type="text" size="60" name="MemberEmail">
    <% if (MVNForumConfig.getRequireActivation()) {%>
      <br/><span class="warning">[mvnforum.user.addmember.correct_email_remind]</span>
    <% } %>
    </td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.email] ([mvnforum.common.retype])</td>
    <td><input type="text" size="60" name="MemberEmailConfirm"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.show_email]</td>
    <td><input type="checkbox" checked size="60" name="MemberEmailVisible" value="yes" class="noborder"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.name_visible]</td>
    <td><input type="checkbox" checked size="60" name="MemberNameVisible" value="yes" class="noborder"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.posts_per_page]</td>
    <td>
      <select name="MemberPostsPerPage">
        <option value="5">5</option>
        <option value="10" selected>10</option>
        <option value="15">15</option>
        <option value="20">20</option>
        <option value="30">30</option>
        <option value="50">50</option>
      </select>
    </td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.language]</td>
    <td>
      <select name="MemberLanguage" size="1">
        <option value="">[mvnforum.common.member.default_language]</option>
<%
Locale[] locales = MVNForumConfig.getSupportedLocales();
for (int i = 0; i < locales.length; i++) {
    Locale locale = locales[i]; %>
        <option value="<%=locale.toString()%>"><%=locale.getDisplayName(locale)%></option>
<% } %>
      </select>
    </td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.time_zone]</td>
    <td>
<%
int selectedTimeZone = 7;
String timeZoneSelectName = "MemberTimeZone";
%>
<%@ include file="inc_timezone_option.jsp"%>
    </td>
  </tr>
<%-- @todo: Should we add the following row:
  <tr class="theader">
    <td colspan="2">Personal data (will not be revealed or given to third parties... or some similiar message? And maybe a link to some privacy statement?</td>
  </tr>
--%>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.first_name]</td>
    <td><input type="text" size="60" name="MemberFirstname" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.last_name]</td>
    <td><input type="text" size="60" name="MemberLastname" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.gender]</td>
    <td>
    <select name="MemberGender" size="1">
      <option value="-1"></option>
      <option value="1">[mvnforum.common.member.male]</option>
      <option value="">[mvnforum.common.member.female]</option>
    </select>
    </td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.member.birthday] (dd/mm/yyyy)</td>
    <td>
<%@ include file="inc_date_option.jsp"%>
    </td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.address]</td>
    <td><input type="text" size="60" name="MemberAddress" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.city]</td>
    <td><input type="text" size="60" name="MemberCity" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.state]</td>
    <td><input type="text" size="60" name="MemberState" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.country]</td>
    <td><input type="text" size="60" name="MemberCountry" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.career]</td>
    <td><input type="text" size="60" name="MemberCareer" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.homepage]</td>
    <td><input type="text" size="60" name="MemberHomepage" value="http://"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.yahoo]</td>
    <td><input type="text" size="60" name="MemberYahoo"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.aol]</td>
    <td><input type="text" size="60" name="MemberAol"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.icq]</td>
    <td><input type="text" size="60" name="MemberIcq"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.msn]</td>
    <td><input type="text" size="60" name="MemberMsn"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.member.cool_link] 1</td>
    <td><input type="text" size="60" name="MemberCoolLink1" value="http://"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>[mvnforum.common.member.cool_link] 2</td>
    <td><input type="text" size="60" name="MemberCoolLink2" value="http://"></td>
  </tr>
<%if (MVNForumConfig.getEnableCaptcha()) {%>
  <tr class="trow1">
    <td nowrap>[mvnforum.common.captcha.challenge]</td>
    <td><img src="captchaimage" alt="[mvnforum.common.captcha.desc]" title="[mvnforum.common.captcha.desc]" border="0"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> [mvnforum.common.captcha.response]</td>
    <td><input type="text" size="60" name="CaptchaResponse" value=""></td>
  </tr>
<%}// end if captcha%>
<%if (currentLocale.equals("vi")) {/*vietnamese here*/%>
  <tr class="trow1">
    <td valign="top" nowrap>Ki&#7875;u g&#245; ti&#7871;ng Vi&#7879;t:</td>
    <td>
      <input type="radio" name="vnselector" value="TELEX" onClick="setTypingMode(1);" class="noborder"> Telex&nbsp;&nbsp;&nbsp;&nbsp;
      <input type="radio" name="vnselector" value="VNI" checked onClick="setTypingMode(2);" class="noborder"> VNI&nbsp;&nbsp;&nbsp;&nbsp;
      <input type="radio" name="vnselector" value="VIQR" onClick="setTypingMode(3);" class="noborder"> VIQR<br>
      <input type="radio" name="vnselector" value="NOVN" onClick="setTypingMode(0);" class="noborder"> Kh&#244;ng s&#7917; d&#7909;ng<br>
      <script language="JavaScript"> setTypingMode(2); </script>
    </td>
  </tr>
<%}// end if vietnamese%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
    <input name="submitbutton" type="button" class="mainoption" value="[mvnforum.user.addmember.button.register]" onClick="javascript:SubmitForm();">
    <input type="reset" value="[mvnforum.common.button.reset]" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
