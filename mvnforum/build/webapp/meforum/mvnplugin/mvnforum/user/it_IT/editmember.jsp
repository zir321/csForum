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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Modifica informazioni Utente</title>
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
  if (isBlank(document.submitform.MemberFirstname, "Nome")) return false;
  if (isBlank(document.submitform.MemberLastname, "Cognome")) return false;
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="myprofile">Profilo Personale</a>&nbsp;&raquo;&nbsp;
    Modifica informazioni Utente
    </td>
  </tr>
</table>
<br/>

<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>

<div align="center" class="messageText">
Attenzione! Stai modificando il profilo di <span class="messageTextBoldRed"><%=memberName%></span>.
Se non sei l'utente <span class="messageTextBoldRed"><%=memberName%></span>, , clicca qui per effettuare il <a href="logout" class="command">Logout</a>
</div>

<form action="updatemember" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Inserisci le seguenti informazioni per modificare il tuo profilo:</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Nome</td>
    <td><input type="text" size="60" name="MemberFirstname" value="<%=memberBean.getMemberFirstname()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Cognome</td>
    <td><input type="text" size="60" name="MemberLastname" value="<%=memberBean.getMemberLastname()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <input type="hidden" name="MemberBirthday" value="<%=DateUtil.getDateDDMMYYYY(memberBean.getMemberBirthday())%>">
  <%--
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Data nascita (dd.mm.yyyy)</td>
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
    <td>Sesso</td>
    <td>
      <select name="MemberGender" size="1">
        <%if (memberBean.getMemberGender() == 1) {%>
        <option value="1" selected>Maschio</option>
        <option value="">Femmina</option>
        <%} else {%>
        <option value="1">Maschio</option>
        <option value="" selected>Femmina</option>
        <%}%>
      </select>
    </td>
  </tr>
  <%--<input type="hidden" name="MemberEmailVisible" value="yes">--%>
  <tr class="trow1">
    <td>Email visibile</td>
    <td>
      <input type="checkbox" name="MemberEmailVisible" value="yes" class="noborder"
      <%if (memberBean.getMemberEmailVisible() == 1) {%>checked<%}%>
      >
    </td>
  </tr>
  <%--<input type="hidden" name="MemberNameVisible" value="yes">--%>
  <tr class="trow2">
    <td>Nome visibile</td>
    <td>
      <input type="checkbox" name="MemberNameVisible" value="yes" class="noborder"
      <%if (memberBean.getMemberNameVisible() == 1) {%>checked<%}%>
      >
    </td>
  </tr>
  <tr class="trow2">
    <td>Messaggi per pagina</td>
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
    <td>Lingua</td>
    <td>
      <select name="MemberLanguage" size="1">
        <option value="">Lingua predefinita</option>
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
    <td>Pelle</td>
    <td><input type="text" size="60" name="MemberSkin" readonly value="<%=memberBean.getMemberSkin()%>"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberOption" value="0">
  <%--
  <tr class="trow1">
    <td>Opzioni Utente</td>
    <td><input type="text" size="60" name="MemberOption" readonly value="<%=memberBean.getMemberOption()%>"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberMessageOption" value="0">
  <%--
  <tr class="trow2">
    <td>Opzioni Private</td>
    <td><input type="text" size="60" name="MemberMessageOption" readonly value="<%=memberBean.getMemberMessageOption()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Indirizzo</td>
    <td><input type="text" size="60" name="MemberAddress" value="<%=memberBean.getMemberAddress()%>" onkeyup="initTyper(this);"></td>
  </tr>
  --%>
  <input type="hidden" name="MemberCity" value="<%=memberBean.getMemberCity()%>">
  <%--
  <tr class="trow1">
    <td>Citt&agrave;</td>
    <td><input type="text" size="60" name="MemberCity" value="<%=memberBean.getMemberCity()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td>Provincia</td>
    <td><input type="text" size="60" name="MemberState" value="<%=memberBean.getMemberState()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td>Stato</td>
    <td><input type="text" size="60" name="MemberCountry" value="<%=memberBean.getMemberCountry()%>" onkeyup="initTyper(this);"></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Telefono</td>
    <td><input type="text" size="60" name="MemberPhone" value="<%=memberBean.getMemberPhone()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Cellulare</td>
    <td><input type="text" size="60" name="MemberMobile" value="<%=memberBean.getMemberMobile()%>"></td>
  </tr>
  <tr class="trow1">
    <td>Fax</td>
    <td><input type="text" size="60" name="MemberFax" value="<%=memberBean.getMemberFax()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Professione</td>
    <td><input type="text" size="60" name="MemberCareer" value="<%=memberBean.getMemberCareer()%>" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td>Fuso orario</td>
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
    <td>Sito personale</td>
    <td><input type="text" size="60" name="MemberHomepage" value="<%=memberBean.getMemberHomepage()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Sito internet preferito 1</td>
    <td><input type="text" size="60" name="MemberCoolLink1" value="<%=memberBean.getMemberCoolLink1()%>"></td>
  </tr>
  <tr class="trow1">
    <td>Sito internet preferito 2</td>
    <td><input type="text" size="60" name="MemberCoolLink2" value="<%=memberBean.getMemberCoolLink2()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Yahoo ID</td>
    <td><input type="text" size="60" name="MemberYahoo" value="<%=memberBean.getMemberYahoo()%>"></td>
  </tr>
  <tr class="trow1">
    <td>AOL ID</td>
    <td><input type="text" size="60" name="MemberAol" value="<%=memberBean.getMemberAol()%>"></td>
  </tr>
  <tr class="trow2">
    <td>ICQ ID</td>
    <td><input type="text" size="60" name="MemberIcq" value="<%=memberBean.getMemberIcq()%>"></td>
  </tr>
  <tr class="trow1">
    <td>MSN ID</td>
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
      <input type="button" name="submitbutton" value="Modifica Informazioni" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="Reset" value="Cancella" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>

