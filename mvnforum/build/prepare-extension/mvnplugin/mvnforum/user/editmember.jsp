<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/editmember.jsp,v 1.2 2004/10/08 13:55:02 Ziska Exp $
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
<%@ page import="java.util.Locale,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.util.DateUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConfig" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - [mvnforum.user.editmember.title]</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>

<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.submitform.MemberFirstname, "[mvnforum.common.member.first_name]")) return false;
  if (isBlank(document.submitform.MemberLastname, "[mvnforum.common.member.last_name]")) return false;
  return true;
}
</script>

<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="myprofile">[mvnforum.user.header.my_profile]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.user.editmember.title]
    </td>
  </tr>
</table>
<br/>

<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>

<div align="center" class="messageText">
[mvnforum.user.editmember.login_as] <span class="messageTextBoldRed"><%=memberName%></span>.
[mvnforum.user.editmember.if_not] <span class="messageTextBoldRed"><%=memberName%></span>, [mvnforum.user.editmember.click_here] <a href="logout" class="command">[mvnforum.user.header.logout]</a>
</div>

<form action="updatemember" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">[mvnforum.user.editmember.prompt]</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> [mvnforum.common.member.first_name]</td>
    <td><input type="text" size="60" name="MemberFirstname" value="<%=memberBean.getMemberFirstname()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> [mvnforum.common.member.last_name]</td>
    <td><input type="text" size="60" name="MemberLastname" value="<%=memberBean.getMemberLastname()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <input type="hidden" name="MemberBirthday" value="<%=DateUtil.getDateDDMMYYYY(memberBean.getMemberBirthday())%>">
  <%--
  <tr class="trow1">
    <td><span class="requiredfield">*</span> [mvnforum.common.member.birthday] (dd.mm.yyyy)</td>
    <td><input type="text" size="60" name="MemberBirthday" value="<%=DateUtil.getDateDDMMYYYY(memberBean.getMemberBirthday())%>">
  --%>
    <%--
    minhnn: if use this, need a way to set the correct current value
    <select name="MemberBirthdayDate" size="1">
      <%for(int i=1;i<32;i++){%>
       <option><%=i%></option>
       <%}%>
    </select>
    <select name="MemberBirthdayMonth" size="1">
      <%for(int i=1;i<13;i++){%>
       <option><%=i%></option>
       <%}%>
    </select>
    <input type="text" name = "MemberBirthdayYear" size=4>
    </td>
  </tr>
  --%>
  <%--<input type="hidden" name="MemberGender" value="1">--%>
  <tr class="trow2">
    <td>[mvnforum.common.member.gender]</td>
    <td>
      <select name="MemberGender" size="1">
        <%if (memberBean.getMemberGender() == 1) {%>
        <option value="1" selected>[mvnforum.common.member.male]</option>
        <option value="">[mvnforum.common.member.female]</option>
        <%} else {%>
        <option value="1">[mvnforum.common.member.male]</option>
        <option value="" selected>[mvnforum.common.member.female]</option>
        <%}%>
      </select>
    </td>
  </tr>
  <%--<input type="hidden" name="MemberEmailVisible" value="yes">--%>
  <tr class="trow1">
    <td>[mvnforum.common.member.show_email]</td>
    <td>
      <input type="checkbox" name="MemberEmailVisible" value="yes" class="noborder"
      <%if (memberBean.getMemberEmailVisible() == 1) {%>checked<%}%>
      >
    </td>
  </tr>
  <%--<input type="hidden" name="MemberNameVisible" value="yes">--%>
  <tr class="trow2">
    <td>[mvnforum.common.member.name_visible]</td>
    <td>
      <input type="checkbox" name="MemberNameVisible" value="yes" class="noborder"
      <%if (memberBean.getMemberNameVisible() == 1) {%>checked<%}%>
      >
    </td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.posts_per_page]</td>
    <td>
      <select name="MemberPostsPerPage">
      <%
      int postPageArray[] = {5, 10, 15, 20, 30, 50};
      for (int i=0; i<postPageArray.length; i++) { %>
        <option value="<%=postPageArray[i]%>"<%if (postPageArray[i]==memberBean.getMemberPostsPerPage()) {%>selected<%}%>>
          <%=postPageArray[i]%>
        </option>
      <% }//for %>
      </select>
    </td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.language]</td>
    <td>
      <select name="MemberLanguage" size="1">
        <option value="">[mvnforum.common.member.default_language]</option>
<%
Locale[] locales = MVNForumConfig.getSupportedLocales();
for (int i = 0; i < locales.length; i++) {
    Locale locale = locales[i]; %>
        <option value="<%=locale.toString()%>"<%if (memberBean.getMemberLanguage().equals(locale.toString())) {%>selected<%}%>>
          <%=locale.getDisplayName(locale)%>
        </option>
<% } %>
      </select>
    </td>
  </tr>
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.skin]</td>
    <td><input type="text" size="60" name="MemberSkin" readonly value="<%=memberBean.getMemberSkin()%>"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberOption" value="0">
  <%--
  <tr class="trow1">
    <td>[mvnforum.common.member.member_option]</td>
    <td><input type="text" size="60" name="MemberOption" readonly value="<%=memberBean.getMemberOption()%>"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberMessageOption" value="0">
  <%--
  <tr class="trow2">
    <td>[mvnforum.common.member.private_option]</td>
    <td><input type="text" size="60" name="MemberMessageOption" readonly value="<%=memberBean.getMemberMessageOption()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.address]</td>
    <td><input type="text" size="60" name="MemberAddress" value="<%=memberBean.getMemberAddress()%>" onkeyup="initTyper(this);"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberCity" value="<%=memberBean.getMemberCity()%>">
  <%--
  <tr class="trow1">
    <td>[mvnforum.common.member.city]</td>
    <td><input type="text" size="60" name="MemberCity" value="<%=memberBean.getMemberCity()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.state]</td>
    <td><input type="text" size="60" name="MemberState" value="<%=memberBean.getMemberState()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.country]</td>
    <td><input type="text" size="60" name="MemberCountry" value="<%=memberBean.getMemberCountry()%>" onkeyup="initTyper(this);"></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>[mvnforum.common.member.phone]</td>
    <td><input type="text" size="60" name="MemberPhone" value="<%=memberBean.getMemberPhone()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.mobile]</td>
    <td><input type="text" size="60" name="MemberMobile" value="<%=memberBean.getMemberMobile()%>"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.fax]</td>
    <td><input type="text" size="60" name="MemberFax" value="<%=memberBean.getMemberFax()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.career]</td>
    <td><input type="text" size="60" name="MemberCareer" value="<%=memberBean.getMemberCareer()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.time_zone]</td>
    <td>
<%
int selectedTimeZone = memberBean.getMemberTimeZone();
String timeZoneSelectName = "MemberTimeZone";
%>
<%@ include file="inc_timezone_option.jsp"%>
    </td>
  </tr>
  <%--
  <tr class="trow1">
    <td>[mvnforum.common.member.homepage]</td>
    <td><input type="text" size="60" name="MemberHomepage" value="<%=memberBean.getMemberHomepage()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.cool_link] 1</td>
    <td><input type="text" size="60" name="MemberCoolLink1" value="<%=memberBean.getMemberCoolLink1()%>"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.cool_link] 2</td>
    <td><input type="text" size="60" name="MemberCoolLink2" value="<%=memberBean.getMemberCoolLink2()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.yahoo]</td>
    <td><input type="text" size="60" name="MemberYahoo" value="<%=memberBean.getMemberYahoo()%>"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.aol]</td>
    <td><input type="text" size="60" name="MemberAol" value="<%=memberBean.getMemberAol()%>"></td>
  </tr>
  <tr class="trow2">
    <td>[mvnforum.common.member.icq]</td>
    <td><input type="text" size="60" name="MemberIcq" value="<%=memberBean.getMemberIcq()%>"></td>
  </tr>
  <tr class="trow1">
    <td>[mvnforum.common.member.msn]</td>
    <td><input type="text" size="60" name="MemberMsn" value="<%=memberBean.getMemberMsn()%>"></td>
  </tr>
  --%>
<%if (currentLocale.equals("vi")) {/*vietnamese here*/%>
  <tr class="trow2">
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
      <input type="button" name="submitbutton" value="[mvnforum.user.editmember.button.edit_info]" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="Reset" value="[mvnforum.common.button.reset]" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

