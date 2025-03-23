<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/editmember.jsp,v 1.3 2004/11/03 14:52:22 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.3 $
 - $Date: 2004/11/03 14:52:22 $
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
<%@ page import="net.myvietnam.mvncore.util.DateUtil,
                 com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Edit Member</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.submitform.MemberFirstname, "First Name")) return false;
  if (isBlank(document.submitform.MemberLastname, "Last Name")) return false;
  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>
<%
MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");
%>
<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="usermanagement">User Management</a>&nbsp;&raquo;&nbsp;
    Member: <a class="nav" href="viewmember?memberid=<%=memberBean.getMemberID()%>"><%=memberBean.getMemberName()%></a>&nbsp;&raquo;&nbsp;
    Edit Member
    </td>
  </tr>
</table>
<br/>

<form action="editmemberprocess" method="post" name="submitform">
<input type="hidden" name="MemberID" value="<%=memberBean.getMemberID()%>">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Edit Member information:</td>
  </tr>
  <tr class="trow1">
    <td><span class="requiredfield">*</span> First Name</td>
    <td><input type="text" name="MemberFirstname" size="60" value="<%=memberBean.getMemberFirstname()%>"></td>
  </tr>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Last Name</td>
    <td><input type="text" name="MemberLastname" size="60" value="<%=memberBean.getMemberLastname()%>"></td>
  </tr>
  <%--<input type="hidden" name="MemberEmailVisible" value="yes">--%>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Show Email</td>
    <td><input type="checkbox" name="MemberEmailVisible" value="yes" class="noborder"
    <%if (memberBean.getMemberEmailVisible() == 1) {%>
    checked
    <%}%>
    ></td>
  </tr>
  <%--<input type="hidden" name="MemberNameVisible" value="yes">--%>
  <tr class="trow2">
    <td>Name Visible</td>
    <td>
      <input type="checkbox" name="MemberNameVisible" value="yes" class="noborder"
      <%if (memberBean.getMemberNameVisible() == 1) {%>checked<%}%>
      >
    </td>
  </tr>
  <%--
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Address</td>
    <td><input type="text" name="MemberAddress" size="60" value="<%=memberBean.getMemberAddress()%>"></td>
  </tr>
  --%>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Location</td>
    <td><input type="text" name="MemberCity" size="60" value="<%=memberBean.getMemberCity()%>"></td>
  </tr>
  <%--
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Country</td>
    <td><input type="text" name="MemberCountry" size="60" value="<%=memberBean.getMemberCountry()%>"></td>
  </tr>
  --%>
  <%--<input type="hidden" name="MemberGender" value="1">--%>
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Gender</td>
    <td>
      <select name="MemberGender" size="1">
        <%if (memberBean.getMemberGender() == 1) {%>
        <option value="1" selected>Male</option>
        <option value="">Female</option>
        <%} else {%>
        <option value="1">Male</option>
        <option value="" selected>Female</option>
        <%}%>
      </select>
    </td>
  </tr>
  <%--
  --%>
  <input type="hidden" name="MemberBirthday" value="<%=DateUtil.getDateDDMMYYYY(memberBean.getMemberBirthday())%>">
  <%--
  <tr class="trow1">
    <td><span class="requiredfield">*</span> Birthday (dd/mm/yy)</td>
    <td><input type="text" name="MemberBirthday" size="60" value="<%=DateUtil.getDateDDMMYYYY(memberBean.getMemberBirthday())%>"></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>Posts Per page</td>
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
  <tr class="trow2">
    <td><span class="requiredfield">*</span> Career</td>
    <td><input type="text" name="MemberCareer" size="60" value="<%=memberBean.getMemberCareer()%>"></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>Home page</td>
    <td><input type="text" name="MemberHomepage" size="60" value="<%=memberBean.getMemberHomepage()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Yahoo ID</td>
    <td><input type="text" name="MemberYahoo" size="60" value="<%=memberBean.getMemberYahoo()%>"></td>
  </tr>
  <tr class="trow1">
    <td>AOL ID</td>
    <td><input type="text" name="MemberAol" size="60" value="<%=memberBean.getMemberAol()%>"></td>
  </tr>
  <tr class="trow2">
    <td>ICQ ID</td>
    <td><input type="text" name="MemberIcq" size="60" value="<%=memberBean.getMemberIcq()%>"></td>
  </tr>
  <tr class="trow1">
    <td>Signature</td>
    <td><input type="text" name="MemberSignature" size="60" value="<%=memberBean.getMemberSignature()%>"></td>
  </tr>
  <tr class="trow2">
    <td>Enable</td>
    <td><input type="checkbox" name="MemberEnable" value="on" class="noborder"<%if (memberBean.getMemberStatus() == 1) {%> checked <%}%>></td>
  </tr>
  --%>
  <tr class="trowfinal">
    <td colspan="2" align="center">
      <input type="button" name="submitbutton" value="Edit this Member" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="Reset" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
