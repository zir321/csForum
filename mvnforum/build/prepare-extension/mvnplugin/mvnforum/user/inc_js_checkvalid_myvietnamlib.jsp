<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/inc_js_checkvalid_myvietnamlib.jsp,v 1.3 2004/10/15 13:17:33 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.3 $
 - $Date: 2004/10/15 13:17:33 $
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
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/myvietnam.js"></script>
<script language="JavaScript">
function isBlank(field, strBodyHeader) {
    strTrimmed = trim(field.value);
    if (strTrimmed.length > 0) return false;
    alert("\"" + strBodyHeader + "\" [mvnforum.common.js.prompt.fieldrequired]");
    field.focus();
    return true;
}
function isEmail(field, strBodyHeader){
    emailStr = field.value;
    if(emailStr.length == 0) return true;
    if(!complexEmailCheck(emailStr)) {
        alert(strBodyHeader + " [mvnforum.common.js.prompt.invalidemail]");
        field.focus();
        return false;
    }
    return true;
}
function isValidDate(field, strBodyHeader){

    dateStr = field.value;
    if(dateStr.length == 0) return true;
    if(!isDateString(dateStr)) {
        alert(strBodyHeader + " [mvnforum.common.js.prompt.invaliddate]");
        field.focus();
        return false;
    }
    return true;
}
function emptyFormFields(formFields) {
  formStr = formFields.value;
  if (formStr.length = 0) return true;
  pos = formStr.indexOf('=');
  while (pos != -1) {
    if (pos+1 < formStr.length) {
      if (formStr.charAt(pos+1) != '&') {
        return false;
      }
    } else {
      break;
    }
    formStr = formStr.substring(pos+1);
    pos = formStr.indexOf('=');
  }
  return true;
}
</script>
