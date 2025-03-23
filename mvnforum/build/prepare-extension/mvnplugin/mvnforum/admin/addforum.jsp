<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/addforum.jsp,v 1.2 2004/09/15 16:41:22 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.2 $
 - $Date: 2004/09/15 16:41:22 $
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
<%@ page import="java.util.*,
                 com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - Add Forum</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>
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
  if (isBlank(document.submitform.CategoryID, "Category Name")) return false;
  if (isBlank(document.submitform.ForumName, "Forum Name")) return false;

  return true;
}
</script>

<%@ include file="header.jsp"%>
<br/>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="<%=indexUrl%>"><%=MyUtil.replaceForumName("csForum")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="index">Admin CP</a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="forummanagement">Forum Management</a>&nbsp;&raquo;&nbsp;
    Add Forum
    </td>
  </tr>
</table>
<br/>

<form action="addforumprocess" method="post" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2">Add new Forum:</td>
  </tr>
  <tr class="trow1">
    <td valign="top">Category Name:</td>
    <td>
    <select name="CategoryID">
      <option value="">Select a Forum Category</option>
<%
int categoryID = 0;
try {
    categoryID = ParamUtil.getParameterInt(request, "category");
} catch (Exception ex) {}

Collection categoryBeans = CategoryCache.getInstance().getBeans();
for (Iterator catIterator = categoryBeans.iterator(); catIterator.hasNext(); ) {
    CategoryBean categoryBean = (CategoryBean)catIterator.next();
%>
      <option value="<%=categoryBean.getCategoryID()%>" <%if (categoryBean.getCategoryID() == categoryID) {%>selected<%}%>><%=MyUtil.filterCategoryName(categoryBean,onlineUser)%></option>
<%} //for%>
    </select>
    </td>
  </tr>
  <tr class="trow2">
    <td valign="top">Forum Name:</td>
    <td><input type="text" name="ForumName" size="60" onkeyup="initTyper(this);"></td>
  </tr>
  <tr class="trow1">
    <td valign="top">Forum Description:</td>
    <td><textarea cols="60" rows="10" name="ForumDesc" onkeyup="initTyper(this);"></textarea></td>
  </tr>
  <tr class="trow2">
    <td>Forum Status:</td>
    <td>
      <select name="ForumStatus" style="width: 220px;">
        <option value="0" selected>Normal</option>
        <option value="1">Disabled</option>
        <option value="2">Locked</option>
        <option value="3">Closed</option>
      </select>
    </td>
  </tr>
  <tr class="trow1">
    <td>Forum Type:</td>
    <td>
      <select name="ForumType" style="width: 220px;">
        <option value="0" selected>Normal</option>
        <option value="1">Private</option>
        <option value="2">Support</option>
        <option value="3">Archive</option>
        <option value="4">Competition</option>
      </select>
    </td>
  </tr>
  <tr class="trow2">
    <td>Forum Form:</td>
    <td>
      <select name="ForumForm" style="width: 220px;">
        <option value="0" selected>No</option>
        <option value="1">FORM</option>
        <option value="2">PLAN</option>
        <option value="3">PROZ</option>
        <option value="4">PROT</option>
        <option value="5">ACTI</option>
        <option value="6">ARCH</option>
        <option value="7">COLL</option>
        <option value="8">TASK</option>
        <option value="9">FLOW</option>
        <option value="10">TICK</option>
        <option value="11">ADRE</option>
        <option value="12">ADVO</option>
      </select>
    </td>
  </tr>
  <tr class="trow1">
    <td>Moderation Mode:</td>
    <td>
      <select name="ForumModerationMode" style="width: 220px;">
        <option value="0" selected>System Default</option>
        <option value="1">No Moderation</option>
        <option value="2">Thread and Post Moderation</option>
        <option value="3">Only Thread Moderation</option>
        <option value="4">Only Post Moderation</option>
      </select>
    </td>
  </tr>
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
      <input type="button" name="submitbutton" value="Add Forum" onclick="javascript:SubmitForm();" class="mainoption">
      <input type="reset" value="Reset" class="liteoption">
    </td>
  </tr>
</table>
</form>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
