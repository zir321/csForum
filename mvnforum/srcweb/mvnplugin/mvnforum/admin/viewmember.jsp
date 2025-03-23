<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/admin/viewmember.jsp,v 1.3 2004/11/03 14:52:22 Ziska Exp $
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
 - @author: Igor Manic   imanic@users.sourceforge.net
 --%>
<%@ page contentType="text/html;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="com.mvnforum.db.*,
                 com.mvnforum.MVNForumConfig,
                 com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.MVNForumConstant" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<html>
<head>
  <title><%=MyUtil.replaceForumName("csForum")%> - View Member Information</title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<body leftmargin="0" topmargin="0">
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
    View Member Information
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="pagedesc">
<% if (MVNForumConfig.getEnableAvatar()) { %>
    <td width="150" align="center" valign="middle">
<% if (memberBean.getMemberAvatar().length() > 0) { %>
    <img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="This member's avatar.">
<% } else { %>
    <img src="<%=contextPath%>/mvnplugin/mvnforum/images/user/no_picture.gif" border="0" alt="This member have not chosen avatar.">
<% } %>
    </td>
<% } %>    
    <td valign="top" nowrap>
    <%--<a class="command" href="#">Edit Information</a><br/>--%>
    <a class="command" href="editmember?memberid=<%=memberBean.getMemberID()%>">Edit Member</a><br/>
    <a class="command" href="editmembertitle?memberid=<%=memberBean.getMemberID()%>">Edit Member Title</a><br/>
    <a class="command" href="changeemail?memberid=<%=memberBean.getMemberID()%>">Change Member Email</a><br>
    <a class="command" href="resetsignatureprocess?memberid=<%=memberBean.getMemberID()%>">Reset Member Signature</a><br/>
    <% if (MVNForumConfig.getEnableAvatar()) { %>
    <a class="command" href="resetavatarprocess?memberid=<%=memberBean.getMemberID()%>">Reset Member Avatar</a><br/>
    <%}%>
    <a class="command" href="resetactivationprocess?memberid=<%=memberBean.getMemberID()%>">Reset Member Activation</a><br/>
    <a class="command" href="activatememberprocess?memberid=<%=memberBean.getMemberID()%>">Activate Member</a><br/>
    <a class="command" href="deletewatch?memberid=<%=memberBean.getMemberID()%>">Delete All Watches</a><br/>
    <a class="command" href="editmemberpermission?memberid=<%=memberBean.getMemberID()%>">Edit Global Member Permissions</a><br/>
    <a class="command" href="assignforumtomember?memberid=<%=memberBean.getMemberID()%>">Edit Forum-Specific Member Permissions</a><br/>
    <% if ((memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_ADMIN) &&
           (memberBean.getMemberID()!=0) &&
           (memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_GUEST) &&
           (memberBean.getMemberPostCount()==0)) { %>
    <a class="command" href="deletemember?memberid=<%=memberBean.getMemberID()%>">Delete this Member (no posts)</a> <span class="warning"><b>[Warning!!!]</b></span>
    <% } %>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" align="center" cellpadding="3" cellspacing="1">
  <tr class="theader">
    <td colspan="2">Member Information:</td>
  </tr>
  <tr class="trow1">
    <td width="25%">Member ID</td>
    <td>
      <b><%=memberBean.getMemberName()%></b>
      <%if ( memberBean.getMemberTitle().length()>0 ) {%>(<%=memberBean.getMemberTitle()%>)<%}%>
      <%if ( onlineUserManager.isUserOnline(memberBean.getMemberName()) ) {%><font color="#008000">(Online)</font><%} else {%>(Offline)<%}%>
      <%if (memberBean.getMemberActivateCode()!=null && memberBean.getMemberActivateCode().length()>0 ) {
          if (memberBean.getMemberActivateCode().equals("activated")) {%> 
            <span style="color:#008000">(Activated)</span>
        <%} else {%> 
            <span style="color:blue">(Pending)</span>
        <%}%>
      <%} else {%> 
        <span style="color:red">(Not Activated)</span>
      <%}%>
    </td>
    </td>
  </tr>
  <tr class="trow2">
    <td>First Name</td>
    <td><%=memberBean.getMemberFirstname()%></td>
  </tr>
  <tr class="trow1">
    <td>Last Name</td>
    <td><%=memberBean.getMemberLastname()%></td>
  </tr>
  <tr class="trow2">
    <td>E-mail</td>
    <td>
      <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
      <%} else {%>
      <a href="mailto:<%=memberBean.getMemberEmail()%>"><%=memberBean.getMemberEmail()%></a>
      <%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>Show Email</td>
    <td>
      <%if ((memberBean.getMemberID()==0) || (memberBean.getMemberID()==MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>
      N/A
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberEmailVisible()==1 ? "yes" : "no"%>.gif">
      <%}%>
    </td>
  </tr>
  <tr class="trow2">
    <td>Post per Page</td>
    <td><%=memberBean.getMemberPostsPerPage()%></td>
  </tr>
  <tr class="trow2">
    <td>Name Visible</td>
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/<%=memberBean.getMemberNameVisible()==1 ? "yes" : "no"%>.gif"></td>
  </tr>

<%if ((memberBean.getMemberID()!=0) && (memberBean.getMemberID()!=MVNForumConstant.MEMBER_ID_OF_GUEST)) {%>

  <%--
  <tr class="trow1">
    <td>Address</td>
    <td><%=memberBean.getMemberAddress()%></td>
  </tr>
  --%>
  <tr class="trow2">
    <td>Location</td>
    <td><%=memberBean.getMemberCity()%></td>
  </tr>
  <%--
  <tr class="trow1">
    <td>State</td>
    <td><%=memberBean.getMemberState()%></td>
  </tr>
  <tr class="trow2">
    <td>Country</td>
    <td><%=memberBean.getMemberCountry()%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Telefon</td>
    <td><%=memberBean.getMemberPhone()%></td>
  </tr>
  <tr class="trow2">
    <td>Mobiltelefon</td>
    <td><%=memberBean.getMemberMobile()%></td>
  </tr>
  <tr class="trow1">
    <td>Fax</td>
    <td><%=memberBean.getMemberFax()%></td>
  </tr>
  <tr class="trow1">
    <td>Gender</td>
    <td>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="Male"> Male
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="Female"> Female
      <%}%>
    </td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Birthday</td>
    <td><%=onlineUser.getGMTDateFormat(memberBean.getMemberBirthday(), false)%></td>
  </tr>
  --%>
  <tr class="trow1">
    <td>Career</td>
    <td><%=memberBean.getMemberCareer()%></td>
  </tr>
  <%--
  <tr class="trow2">
    <td>Home page</td>
    <td><%=memberBean.getMemberHomepage()%></td>
  </tr>
  <tr class="trow1">
    <td>Cool Link 1</td>
    <td><%=memberBean.getMemberCoolLink1()%></td>
  </tr>
  <tr class="trow2">
    <td>Cool Link 2</td>
    <td><%=memberBean.getMemberCoolLink2()%></td>
  </tr>
  <tr class="trow1">
    <td>Yahoo ID</td>
    <td><%if (memberBean.getMemberYahoo().length() > 0) {%><a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberYahoo()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberYahoo()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>AOL ID</td>
    <td><%if (memberBean.getMemberAol().length() > 0) {%><a href="aim:goim?screenname=<%=memberBean.getMemberAol()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberAol()%><%}%></td>
  </tr>
  <tr class="trow1">
    <td>ICQ ID</td>
    <td><%if (memberBean.getMemberIcq().length() > 0) {%><a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>"></a>&nbsp;&nbsp;&nbsp;<%=memberBean.getMemberIcq()%><%}%></td>
  </tr>
  <tr class="trow2">
    <td>MSN ID</td>
    <td><%=memberBean.getMemberMsn()%></td>
  </tr>
  --%>

<%} /*if (!guest)*/%>

  <tr class="trow2">
    <td>Signature</td>
    <td><%=memberBean.getMemberSignature()%></td>
  </tr>
  <tr class="trow1">
    <td>Join Date</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberCreationDate())%></td>
  </tr>
  <tr class="trow2">
    <td>Last Login</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberLastLogon())%></td>
  </tr>
  <tr class="trow1">
    <td>Last profile update</td>
    <td><%=onlineUser.getGMTTimestampFormat(memberBean.getMemberModifiedDate())%></td>
  </tr>
  <tr class="trow2">
    <td>Posts</td>
    <td><%=memberBean.getMemberPostCount()%></td>
  </tr>
  <tr class="trow1">
    <td>Views</td>
    <td><%=memberBean.getMemberViewCount()%></td>
  </tr>
</table>
<%--
@todo: show these information
MemberOption, MemberStatus, MemberMessageCount, MemberMessageOption
MemberWarnCount, MemberVoteCount, MemberVoteTotalStars, MemberRewardPoints, MemberTitle
MemberTimeZone, MemberSkin, MemberLanguage,
MemberPhone, MemberMobile, MemberFax,
not available to public: MemberPostsPerPage
--%>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
