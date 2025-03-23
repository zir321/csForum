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
<html dir="ltr">
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Registrazione Utente</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
  <% if (MVNForumConfig.getRequireActivation()) {%>
    alert("Controlla il tuo indirizzo email, per ricevere le istruzioni su come attivare il tuo account.");
  <% } %>
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  var field,temp;
  if (isBlank(document.submitform.MemberName,"Username")) return false;

  field=document.submitform.MemberMatkhau;
  temp=field.value
  if (isBlank(field, "Password")) return false;
  //Check Password's length
  if (temp.length < 3) {
    alert("La password deve contenere almeno 3 caratteri.");
    field.focus();
    return false;
  }

  field=document.submitform.MemberMatkhauConfirm;
  if (isBlank(field, "Password (ripeti)")) return false;

  if (temp!=field.value){
    alert("Password non corrispondono."); return false;
  }

  field=document.submitform.MemberEmail;
  temp=field.value
  if (isBlank(field, "Email")) return false;
  if (!isEmail(field, "Email")) return false;

  field=document.submitform.MemberEmailConfirm;
  if (isBlank(field, "Email (ripeti)")) return false;
  if (!isEmail(field, "Email")) return false;

  if (temp!=field.value){
    alert("Email non corrispondono."); return false;
  }

  if (isBlank(document.submitform.MemberFirstname, "Nome")) return false;

  if (isBlank(document.submitform.MemberLastname, "Cognome")) return false;

  if (document.submitform.MemberGender.value == "-1") {
    alert("Sesso e' un campo richiesto."); return false;
  }

  if (document.submitform.day.value=="") {
    alert("Data nascita e' un campo richiesto."); return false;
  }

  if (document.submitform.month.value=="") {
    alert("Data nascita e' un campo richiesto."); return false;
  }

  if (document.submitform.year.value=="") {
    alert("Data nascita e' un campo richiesto."); return false;
  }

<%if (MVNForumConfig.getEnableCaptcha()) {%>
  if (isBlank(document.submitform.CaptchaResponse, "Immetti i caratteri visualizzati nell'immagine")) return false;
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
    <a class="nav" href="index"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    Registrazione Utente
    </td>
  </tr>
</table>
<br/>

<form action="registermemberprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Inserisci le seguenti informazioni per registrarti</td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> Username</td>
    <td><input type="text" size="60" name="MemberName"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Password</td>
    <td><input type="password" size="60" name="MemberMatkhau"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> Password (ripeti)</td>
    <td><input type="password" size="60" name="MemberMatkhauConfirm"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Email</td>
    <td>
      <input type="text" size="60" name="MemberEmail">
    <% if (MVNForumConfig.getRequireActivation()) {%>
      <br/><span class="warning">L'indirizzo email deve essere corretto, per poter ricevere, dopo la registrazione le istruzioni su come attivare il tuo account. Potrai utilizzare il tuo account solamente dopo averlo attivato.</span>
    <% } %>
    </td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> Email (ripeti)</td>
    <td><input type="text" size="60" name="MemberEmailConfirm"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Email visibile</td>
    <td><input type="checkbox" checked size="60" name="MemberEmailVisible" value="yes" class="noborder"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> Nome visibile</td>
    <td><input type="checkbox" checked size="60" name="MemberNameVisible" value="yes" class="noborder"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>Messaggi per pagina</td>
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
    <td nowrap>Lingua</td>
    <td>
      <select name="MemberLanguage" size="1">
        <option value="">Lingua predefinita</option>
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
    <td nowrap>Fuso orario</td>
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
    <td nowrap><span class="requiredfield">*</span> Nome</td>
    <td><input type="text" size="60" name="MemberFirstname" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Cognome</td>
    <td><input type="text" size="60" name="MemberLastname" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap><span class="requiredfield">*</span> Sesso</td>
    <td>
    <select name="MemberGender" size="1">
      <option value="-1"></option>
      <option value="1">Maschio</option>
      <option value="">Femmina</option>
    </select>
    </td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Data nascita (dd/mm/yyyy)</td>
    <td>
<%@ include file="inc_date_option.jsp"%>
    </td>
  </tr>
  <tr class="trow1">
    <td nowrap>Indirizzo</td>
    <td><input type="text" size="60" name="MemberAddress" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>Citt&agrave;</td>
    <td><input type="text" size="60" name="MemberCity" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>Provincia</td>
    <td><input type="text" size="60" name="MemberState" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>Stato</td>
    <td><input type="text" size="60" name="MemberCountry" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>Professione</td>
    <td><input type="text" size="60" name="MemberCareer" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>Sito personale</td>
    <td><input type="text" size="60" name="MemberHomepage" value="http://"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>Yahoo ID</td>
    <td><input type="text" size="60" name="MemberYahoo"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>AOL ID</td>
    <td><input type="text" size="60" name="MemberAol"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>ICQ ID</td>
    <td><input type="text" size="60" name="MemberIcq"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>MSN ID</td>
    <td><input type="text" size="60" name="MemberMsn"></td>
  </tr>
  <tr class="trow1">
    <td nowrap>Sito internet preferito 1</td>
    <td><input type="text" size="60" name="MemberCoolLink1" value="http://"></td>
  </tr>
  <tr class="trow2">
    <td nowrap>Sito internet preferito 2</td>
    <td><input type="text" size="60" name="MemberCoolLink2" value="http://"></td>
  </tr>
<%if (MVNForumConfig.getEnableCaptcha()) {%>
  <tr class="trow1">
    <td nowrap>Verifica per la registrazione</td>
    <td><img src="captchaimage" alt="Perch&egrave; per la registrazione devo digitare i caratteri da un'immagine? Digitando i caratteri da un'immagine si &egrave; certi che il modulo di iscrizione viene compilato da una persona e non da un programma automatico. Questa procedura &egrave; molto importante poich&egrave; i pirati informatici utilizzano programmi che tentano di registrare un gran numero di account di servizi Web per creare problemi ad altri utenti, ad esempio inviando messaggi di posta indesiderata o rallentando il servizio accedendo ripetutamente a pi&ugrave; account simultaneamente. Nella maggior parte dei casi, un programma di registrazione automatica non riesce a riconoscere i caratteri nell'immagine." title="Perch&egrave; per la registrazione devo digitare i caratteri da un'immagine? Digitando i caratteri da un'immagine si &egrave; certi che il modulo di iscrizione viene compilato da una persona e non da un programma automatico. Questa procedura &egrave; molto importante poich&egrave; i pirati informatici utilizzano programmi che tentano di registrare un gran numero di account di servizi Web per creare problemi ad altri utenti, ad esempio inviando messaggi di posta indesiderata o rallentando il servizio accedendo ripetutamente a pi&ugrave; account simultaneamente. Nella maggior parte dei casi, un programma di registrazione automatica non riesce a riconoscere i caratteri nell'immagine." border="0"></td>
  </tr>
  <tr class="trow2">
    <td nowrap><span class="requiredfield">*</span> Immetti i caratteri visualizzati nell'immagine</td>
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
    <input name="submitbutton" type="button" class="mainoption" value="Registra" onClick="javascript:SubmitForm();">
    <input type="reset" value="Cancella" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
