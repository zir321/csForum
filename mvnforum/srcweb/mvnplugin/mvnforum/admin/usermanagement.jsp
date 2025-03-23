<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/usermanagement.jsp,v 1.1 2004/09/13 10:03:46 Behravan Exp $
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
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="java.util.*,
                 com.mvnforum.MyUtil" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>

<%@ taglib uri="http://jsptags.com/tags/navigation/pager" prefix="pg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - User Management</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
<%@ include file="inc_js_checkvalid_myvietnamlib.jsp"%>
<script type="text/javascript">
function SubmitForm(){
  if (ValidateForm() ==true ){
    document.submitform.submitbutton.disabled=true;
    document.submitform.submit();
  }
}

function ValidateForm() {
  if (document.submitform.member.value == '' && document.submitform.memberid.value == '' && document.submitform.memberemail.value == '') {
    alert("Please enter MemberID or MemberName or MemberEmail to find member.");
    return false;
  }
  if (!isEmail(document.submitform.memberemail, "E-mail")) return false;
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
    User Management
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="pagedesc">
    <td>
    <strong>User Management</strong> is where you can manage all aspects of your users.
    In this page, you can check the current status (<font color="#008000">Enable</font>/<font color="#FF0080">Disable</font>)
    of each member and can  change the status. If the member's status is <span style="color:#FF0080">Disabled</span>,
    then he cannot login to the system.<br/>
    Choose below tasks to continue:<br/>
    <a href="addmember" class="command">Add new User</a><br/>
    <a href="rankmanagement" class="command">Rank Management</a><br/>
    <a href="sendactivatemailtoallprocess" class="command">Send activation mail to all non-activated members</a><br/>    
    </td>
  </tr>
</table>
<br/>
<%
String sort  = ParamUtil.getParameter(request, "sort");
String order = ParamUtil.getParameter(request, "order");
if (sort.length() == 0) sort = "MemberCreationDate";
if (order.length() == 0) order = "DESC";

int totalMembers = ((Integer)request.getAttribute("TotalMembers")).intValue();
int memberPostsPerPage = onlineUser.getPostsPerPage();
%>

<pg:pager
  url="usermanagement"
  items="<%= totalMembers %>"
  maxPageItems="<%= memberPostsPerPage %>"
  isOffset="true"
  export="offset,currentPageNumber=pageNumber"
  scope="request">
<% String rowsType = "Members"; %>
<%-- keep track of preference --%>
<pg:param name="sort"/>
<pg:param name="order"/>

<form action="viewmember" name="submitform">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="trow1">
    <td>
    <b>Find Member</b>&nbsp;&nbsp;&nbsp; by MemberID: <input type="text" name="memberid" size="5" maxlength="5">
    &nbsp;&nbsp;&nbsp;or by MemberName: <input type="text" name="member">
    &nbsp;&nbsp;&nbsp;or by E-Mail: <input type="text" name="memberemail" size="30">
    <input type="button" name="submitbutton" value="Find Member" onclick="javascript:SubmitForm();" class="mainoption">
    </td>
  </tr>
</table>
</form>
<br/>

<table width="95%" align="center">
  <tr class="messageText">
    <td nowrap>
    <form action="usermanagement">
      Sort by
      <select name="sort">
      <option value="MemberID" <%if (sort.equals("MemberID")) {%>selected<%}%>>Member ID</option>
      <option value="MemberName" <%if (sort.equals("MemberName")) {%>selected<%}%>>Login Name</option>
      <option value="MemberFirstname" <%if (sort.equals("MemberFirstname")) {%>selected<%}%>>First Name</option>
      <option value="MemberLastname" <%if (sort.equals("MemberLastname")) {%>selected<%}%>>Last Name</option>
      <option value="MemberGender" <%if (sort.equals("MemberGender")) {%>selected<%}%>>Gender</option>
      <option value="MemberBirthday" <%if (sort.equals("MemberBirthday")) {%>selected<%}%>>Birthday</option>
      <option value="MemberCreationDate" <%if (sort.equals("MemberCreationDate")) {%>selected<%}%>>Join Date</option>
      <option value="MemberLastLogon" <%if (sort.equals("MemberLastLogon")) {%>selected<%}%>>Last Login</option>
      <option value="MemberViewCount" <%if (sort.equals("MemberViewCount")) {%>selected<%}%>>Views</option>
      <option value="MemberPostCount" <%if (sort.equals("MemberPostCount")) {%>selected<%}%>>Posts</option>
      </select>
      Order
      <select name="order">
      <option value="ASC" <%if (order.equals("ASC")) {%>selected<%}%>>Ascending</option>
      <option value="DESC" <%if (order.equals("DESC")) {%>selected<%}%>>Descending</option>
      </select>

      <input type="button" value="Go" onclick="disabled=true; submit();" class="liteoption">
    </form>
    </td>
  </tr>
</table>

<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>
<form name="deleteuserlist" method="Post">
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td>MemberID</td>
    <td>Name</td>
    <td>E mail</td>
    <td align="center">Join Date</td>
    <td align="center">Status</td>
    <td align="center">Activation Status</td>    
    <td align="center">Action</td>
    <td align="center">Assign Forum</td>
    <td align="center">Global Permission</td>
    <%--<td align="center">Delete List</td>--%>
  </tr>
<%
Collection memberBeans = (Collection) request.getAttribute("MemberBeans");
//int offset = ((Integer)request.getAttribute("offset")).intValue();

boolean odd = false;
for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
    odd = !odd;
    MemberBean memberBean = (MemberBean)iterator.next();
%>
<pg:item>
<%if (odd) {%>
  <tr class="trow1">
<%} else {%>
  <tr class="trow2">
<%}%>
    <td>
      <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/nogender.gif" border="0" alt="Unknown gender">
      <%} else {%>
        <%if (memberBean.getMemberGender() == 1) {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="Male">
        <%} else {%>
        <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="Female">
        <%}%>
      <%}%>
      <%if (memberBean.getMemberStatus() != 0) {%>
        <a class="disabledItem"
      <%} else {%>
        <a class="memberName"
      <%}%>
        href="viewmember?memberid=<%=memberBean.getMemberID()%>"><%=memberBean.getMemberName()%></a>
    </td>
    <td nowrap><%=memberBean.getMemberFirstname()%> <%=memberBean.getMemberLastname()%></td>
    <td>
      <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
      <%} else {%>
      <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
      <%}%>
    </td>
    <td align="center">
      <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
      <%} else {%>
      <%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%>
      <%}%>
    </td>
    <td align="center">
      <b>
      <%if (memberBean.getMemberStatus() == 0) {%>
        <span style="color:#008000">Enabled</span>
      <%} else {%>
        <span style="color:#FF0080">Disabled</span>
      <%}%>
      </b>
    </td>
    <td align="center">
    <%if (memberBean.getMemberActivateCode()!=null && memberBean.getMemberActivateCode().length()>0 ) {
        if (memberBean.getMemberActivateCode().equals("activated")) {%> 
          <span style="color:#008000">Activated</span>
      <%} else {%> 
          <span style="color:blue">Pending</span>
      <%}%>
    <%} else {%> 
      <span style="color:red">Not Activated</span>
    <%}%>
    </td>
    <td align="center">
    <%if ( memberBean.getMemberStatus() == 0 ) {%>
      <a class="command" href="changememberstatusprocess?memberid=<%=memberBean.getMemberID()%>&status=<%=MemberBean.MEMBER_STATUS_DISABLE%>&offset=<%=offset%>">Disable</a>
    <%} else {%>
      <a class="command" href="changememberstatusprocess?memberid=<%=memberBean.getMemberID()%>&status=<%=MemberBean.MEMBER_STATUS_ENABLE%>&offset=<%=offset%>">Enable</a>
    <%}%>
    <br/>
    <% if ((memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_ADMIN) &&
           (memberBean.getMemberID()!=0) &&
           (memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_GUEST) &&
           (memberBean.getMemberPostCount()==0)) { %>
      <a class="command" href="deletemember?memberid=<%=memberBean.getMemberID()%>">Delete</a>
    <%}%>
    </td>
    <td align="center">
      <a class="command" href="assignforumtomember?memberid=<%=memberBean.getMemberID()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/group.gif" border="0" alt="Assign Forum's Permissions for member : <%=memberBean.getMemberName()%>"></a>
    </td>
    <td align="center">
      <a href="editmemberpermission?memberid=<%=memberBean.getMemberID()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/group.gif" border="0" alt="Assign Permissions for member : <%=memberBean.getMemberName()%> "></a>
    </td>
    <%--
    <td align="center">
      <%if (memberBean.getMemberPostCount() == 0) {%>
      <input type="checkbox" name="delete" value="<%=memberBean.getMemberID()%>">
      <%}%>
    </td>
    --%>
  </tr>
</pg:item>
<%
}//for
if (memberBeans.size() == 0) { %>
  <tr class="trow1"><td colspan="6" align="center"><b>There are no members.</b></td></tr>
<% }//if %>
<%--
<tr>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"></td>
    <td align="center"><input type="submit" value="Delete User List"></td>
</tr>
--%>
</table>

</form>
<table width="95%" align="center">
  <tr>
    <td>
      <%@ include file="inc_pager.jsp"%>
    </td>
  </tr>
</table>

</pg:pager>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
