<%--
 - $Header: C:/home/cvsrepository/kb/csforum-1.0.0-rc3-src/mvnforum/srcweb/mvnplugin/mvnforum/user/addpost.jsp,v 1.9 2005/01/14 16:57:06 Ziska Exp $
 - $Author: Ziska $
 - $Revision: 1.9 $
 - $Date: 2005/01/14 16:57:06 $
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
                 net.myvietnam.mvncore.util.FileUtil,
                 com.mvnforum.MVNForumConfig,
                 java.io.File" %>
<%@ page import="net.myvietnam.mvncore.exception.BadInputException" %>
<%@ page import="net.myvietnam.mvncore.util.ParamUtil" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableEmotionFilter" %>
<%@ page import="net.myvietnam.mvncore.filter.DisableHtmlTagFilter" %>
<%@ page import="net.myvietnam.mvncore.filter.EnableHtmlTagFilter" %>
<%@ page import="com.mvnforum.MVNForumGlobal" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.db.*" %>
<%
/**
 * This page is used to do 2 actions
 * 1. add new post ( action=addnew ), either new thread or reply to a thread
 * 2. edit a post  ( action=update )
 */
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%@ include file="inc_common.jsp"%>
<%
int parentPostID = 0;
try {
    parentPostID = ParamUtil.getParameterInt(request, "parent");
} catch (BadInputException e) {
    // do nothing
}
boolean isQuote = ParamUtil.getParameterBoolean(request, "quote");
boolean isPreviewing = ParamUtil.getParameterBoolean(request, "preview");
boolean attachMore = ParamUtil.getParameterBoolean(request, "AttachMore");
boolean voteThread = false;
Boolean VoteThread = (Boolean)request.getAttribute("VoteThread");
if (VoteThread != null && VoteThread.equals(Boolean.TRUE)) voteThread = true;
boolean titleThread = false;
Boolean TitleThread = (Boolean)request.getAttribute("TitleThread");
if (TitleThread != null && TitleThread.equals(Boolean.TRUE)) titleThread = true;
boolean listThread = false;
Boolean ListThread = (Boolean)request.getAttribute("ListThread");
if (ListThread != null && ListThread.equals(Boolean.TRUE)) listThread = true;
boolean addFavoriteThread = ParamUtil.getParameterBoolean(request, "AddFavoriteParentThread");
boolean addWatchThread = ParamUtil.getParameterBoolean(request, "AddWatchParentThread");
String action = (String)request.getAttribute("action");
if (action == null) action = "";

String mode;
String fullmode;
String replyTopic = "";
String postTopic = "";
String postBody = "";
String formFields = "";
String postIcon = "";
String previewUrl = "";
int threadID = 0;

PostBean postToEdit  = null;// use when edit a post
PostBean parentPostBean = null;//use when reply to a post

if (action.equals("addnew")) {
    previewUrl = "addpost";
    if (parentPostID == 0) {
        mode = "[mvnforum.user.addpost.mode.addnew]";
        fullmode = mode;
        replyTopic = "";
    } else {
        mode = "[mvnforum.user.addpost.mode.reply]";
        // this is the parent of the reply
        parentPostBean = (PostBean)request.getAttribute("ParentPostBean");

        String REPLY_PREFIX = "Re: ";
        String parentPostTopic = parentPostBean.getPostTopic();
        if (parentPostTopic.startsWith(REPLY_PREFIX)) {
            postTopic = parentPostTopic;
        } else {
            postTopic = REPLY_PREFIX + parentPostTopic;
        }
        if (isQuote) {
            postBody = "[quote]" + parentPostBean.getPostBody() + "[/quote]\n";
        }
        replyTopic = parentPostBean.getPostTopic();
        threadID = parentPostBean.getThreadID();
        fullmode = mode + " : " + replyTopic;
    }
} else if (action.equals("update")) {
    previewUrl = "editpost";
    mode = "[mvnforum.user.addpost.mode.update]";
    postToEdit = (PostBean)request.getAttribute("PostToEdit");
    postTopic = postToEdit.getPostTopic();
    postBody = postToEdit.getPostBody();
    formFields = postToEdit.getFormFields();
    postIcon = postToEdit.getPostIcon();
    parentPostID = postToEdit.getParentPostID();
    threadID = postToEdit.getThreadID();
    fullmode = mode + " : " + postTopic;
} else {
    throw new BadInputException("Cannot find the action!");
}

if (isPreviewing) {
    postTopic = ParamUtil.getParameter(request, "PostTopic", true);
    postTopic = DisableHtmlTagFilter.filter(postTopic);// always disable HTML

    postBody  = ParamUtil.getParameter(request, "message", true);// use message instead of MessageBody
    postBody = DisableHtmlTagFilter.filter(postBody);// always disable HTML

    postIcon = ParamUtil.getParameter(request, "PostIcon");
    postIcon = DisableHtmlTagFilter.filter(postIcon);// always disable HTML

    formFields = ParamUtil.getParameter(request, "FormFields", false);

}
%>
<html [mvnforum.common.i18n.html_dir]>
<head>
  <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - <%=fullmode%></title>
<%@ include file="/mvnplugin/mvnforum/meta.jsp"%>
<link href="<%=contextPath%>/mvnplugin/mvnforum/css/style.css" rel="stylesheet" type="text/css">
</head>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/mvncode.js"></script>
<script language="JavaScript1.2" src="<%=contextPath%>/mvnplugin/mvnforum/js/vietuni.js" type="text/javascript"></script>
<script language="JavaScript" src="<%=contextPath%>/mvnplugin/mvnforum/js/mvnnav.js"></script>

<script type="text/javascript">
function SubmitForm() {
  if (ValidateForm() == true ) {
    document.mvnform.submitbutton.disabled=true;
    document.mvnform.previewbutton.disabled=true;
    document.mvnform.submit();
  }
}

function PreviewForm() {
  if (ValidateForm() == true ) {
    document.mvnform.preview.value='true';
    document.mvnform.action='<%=previewUrl%>';
    document.mvnform.submitbutton.disabled=true;
    document.mvnform.previewbutton.disabled=true;
    document.mvnform.submit();
  }
}

function ValidateForm() {
  if (isBlank(document.mvnform.PostTopic, "[mvnforum.user.addpost.topic]")) return false;
  if (isBlank(document.mvnform.message, "[mvnforum.user.addpost.message_body]")) return false;
  if (ValidateFields() == false) return false;
  return true;
}

function ValidateFields() {
  return true;
}

</script>
<!-- Language specific string constants used in mvncode.js -->
<script language="JavaScript">
// DO NOT ADD LINE-BREAKS BETWEEN THE "...." QUOTES!

// MINI-HELP MESSAGES
b_text = "[mvnforum.user.addpost.js.message.boldtext]";
i_text = "[mvnforum.user.addpost.js.message.italictext]";
u_text = "[mvnforum.user.addpost.js.message.ulinetext]";
s_text = "[mvnforum.user.addpost.js.message.stricetext]";

size_text = "[mvnforum.user.addpost.js.message.sizetext]";
font_text = "[mvnforum.user.addpost.js.message.fonttext]";
color_text = "[mvnforum.user.addpost.js.message.colortext]";

url_text = "[mvnforum.user.addpost.js.message.urltext]";
email_text = "[mvnforum.user.addpost.js.message.emailtext]";
img_text = "[mvnforum.user.addpost.js.message.imgtext]";
wmv_text = "[mvnforum.user.addpost.js.message.wmvtext]";
swf_text = "[mvnforum.user.addpost.js.message.swftext]";
mp4_text = "[mvnforum.user.addpost.js.message.mp4text]";
v3d_text = "[mvnforum.user.addpost.js.message.v3dtext]";
i3d_text = "[mvnforum.user.addpost.js.message.i3dtext]";

code_text = "[mvnforum.user.addpost.js.message.codetext]";
php_text = "[mvnforum.user.addpost.js.message.phptext]";
list_text = "[mvnforum.user.addpost.js.message.listtext]";
quote_text = "[mvnforum.user.addpost.js.message.quotetext]";

norm_text = "[mvnforum.user.addpost.js.message.normaltext]";
enha_text = "[mvnforum.user.addpost.js.message.enhancedtext]";

closecurrent_text = "[mvnforum.user.addpost.js.message.tagclose]";
closeall_text = "[mvnforum.user.addpost.js.message.tagcloseall]";

// ERROR MESSAGES
enhanced_only_text = "[mvnforum.user.addpost.js.message.enhanconlytext]";
no_tags_text = "[mvnforum.user.addpost.js.message.notagstext]";
already_open_text = "[mvnforum.user.addpost.js.message.alreadyopentext]";

// TEXT FOR POP-UP PROMPTS
tag_prompt = "[mvnforum.user.addpost.js.prompt.taginput]";
font_formatter_prompt = "[mvnforum.user.addpost.js.prompt.fontformat]";

link_text_prompt = "[mvnforum.user.addpost.js.prompt.linktext]";
link_url_prompt = "[mvnforum.user.addpost.js.prompt.linkurl]";
link_email_prompt = "[mvnforum.user.addpost.js.prompt.email]";

list_type_prompt = "[mvnforum.user.addpost.js.prompt.listtype]";
list_item_prompt = "[mvnforum.user.addpost.js.prompt.listitem]";
</script>

<script language="JavaScript">
function showMoreEmotion() {
    document.getElementById("MoreEmotion").style.display = '';
    document.getElementById("showlink").style.display = 'none';
    document.getElementById("hidelink").style.display = '';
}
function hideMoreEmotion() {
    document.getElementById("MoreEmotion").style.display = 'none';
    document.getElementById("showlink").style.display = '';
    document.getElementById("hidelink").style.display = 'none';
}
function checkPostIcon() {
    var iconToCheck = "<%=EnableHtmlTagFilter.filter(postIcon)%>";
    var currentIcon;
    for (i = 1; i <= 12; i++) {
        currentIcon = document.getElementById("PostIcon" + i);
        if (currentIcon.value == iconToCheck) {
            currentIcon.checked = true;
            break;
        }
    }
}
</script>

<body leftmargin="0" topmargin="0">
<%@ include file="header.jsp"%>
<br/>

<%
CategoryCache categoryCache = CategoryCache.getInstance();
ForumCache forumCache = ForumCache.getInstance();
Collection catBeans = categoryCache.getBeans();
Collection forumBeans = forumCache.getBeans();

int forumID;
if (action.equals("addnew")) {
    if (parentPostID == 0) {// new thread
        forumID = ParamUtil.getParameterInt(request, "forum");
    } else {//reply to a post
        forumID = parentPostBean.getForumID();
    }
} else {//edit mode
    forumID = postToEdit.getForumID();
}
ForumBean currentForumBean = forumCache.getBean(forumID);
String forumName = forumCache.getBean(forumID).getForumName();
CategoryBean curremtCategoryBean = categoryCache.getBean(currentForumBean.getCategoryID());
%>

<table width="95%" align="center">
  <tr class="nav">
    <td><img src="<%=contextPath%>/mvnplugin/mvnforum/images/nav.gif"></td>
    <td width="100%" nowrap>
    <a class="nav" href="index"><%=MyUtil.replaceForumName("[mvnforum.common.nav.index]")%></a>&nbsp;&raquo;&nbsp;
    <a class="nav" href="listforums">[mvnforum.user.listforums.title]</a>&nbsp;&raquo;&nbsp;
    [mvnforum.common.forum]: <a class="nav" href="listthreads?forum=<%=forumID%>"><%=MyUtil.filterCategoryName(curremtCategoryBean,onlineUser) %> / <%=forumName%></a>&nbsp;&raquo;&nbsp;
    <%=mode%>
    <%
    if (action.equals("addnew")) {
        if (parentPostID != 0) {
            out.print(" : " + replyTopic);
        }
    } else if (action.equals("update")) {
        out.print(" : " + postTopic);
    }
    %>
    </td>
  </tr>
</table>
<br/>

<table width="95%" align="center">
  <tr class="messageText"><td>
    <form>
[mvnforum.common.quick_go] &raquo; <select name="FastGoForum" onchange="gotoPage(this.options[this.selectedIndex].value)">
<%
for (Iterator catIter = catBeans.iterator(); catIter.hasNext(); ) {
    CategoryBean catBean = (CategoryBean)catIter.next();
    int catID = catBean.getCategoryID();
    int forumsInCurrentCat = forumCache.getNumberOfBeans(catID);
    if (forumsInCurrentCat == 0) continue; %>
    <%
    int cnt = 0;
    for (Iterator forumIter = forumBeans.iterator(); forumIter.hasNext(); ) {
        ForumBean forumBean = (ForumBean)forumIter.next();
        if (forumBean.getCategoryID() != catID) continue;
        if (permission.canReadPost(forumBean.getForumID()) && (forumBean.getForumStatus() != ForumBean.FORUM_STATUS_DISABLED) ) {
            cnt ++;
            if (cnt == 1){%>
        <option value=""></option>
        <option value="listforums"><%=MyUtil.filterCategoryName(catBean,onlineUser)%></option>
        <option value="">---------------------------------</option>
            <%}%>
        <option value="listthreads?forum=<%=forumBean.getForumID()%>" <%if (forumBean.getForumID() == forumID) {%>selected<%}%>>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=forumBean.getForumName()%></option>
<%      } //if
    } // for forum
}// for category %>
      </select>
    </form>
  </td></tr>
</table>
<br/>

<%if (isPreviewing) {
    MemberBean memberBean = (MemberBean)request.getAttribute("MemberBean");%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="5" align="center">
  <tr class="trow1">
    <td width="155" rowspan="2" valign="top" nowrap>
      <%if (memberBean.getMemberGender() == 1) {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/male.gif" border="0" alt="[mvnforum.common.member.male]" title="[mvnforum.common.member.male]">
      <%} else {%>
      <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/female.gif" border="0" alt="[mvnforum.common.member.female]" title="[mvnforum.common.member.female]">
      <%}%>
      <a href="viewmember?memberid=<%=memberBean.getMemberID()%>" class="memberName"><%=memberBean.getMemberName()%></a>
      <br/>
      <%=(memberBean.getMemberTitle().length() > 0) ? memberBean.getMemberTitle() : MyUtil.getMemberTitle(memberBean.getMemberPostCount())%>
      <br/>
<% if (memberBean.getMemberAvatar().length() > 0) { %>
      <div align="center"><img src="<%=memberBean.getMemberAvatar()%>" border="0" alt="[mvnforum.common.member.avatar.has_avatar]" title="[mvnforum.common.member.avatar.has_avatar]"></div>
<% } else { %>
      <p>
<% } %>
      <br/>
      <%=memberBean.getMemberCountry()%><br/>
      [mvnforum.user.viewthread.joined]: <b><%=onlineUser.getGMTDateFormat(memberBean.getMemberCreationDate())%></b><br/>
      [mvnforum.common.post_count]: <b><%=memberBean.getMemberPostCount()%></b>
    </td>
    <td valign="top">
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td width="100%" rowspan="2" valign="top" class="messageTextBold">
            <%if (postIcon.length() > 0) {
                out.print(EnableEmotionFilter.filter(postIcon + "&nbsp;&nbsp;", ParamUtil.getContextPath() + MVNForumGlobal.EMOTION_DIR));
            } %>
            <%=MyUtil.filter(postTopic, false/*html*/, true/*emotion*/, true/*mvnCode*/, false/*newLine*/, true/*URL*/,onlineUser)%>
          </td>
        </tr>
      </table>
      <% boolean messageInput = true;
      String template = "/mvnplugin/mvnforum/template/Post.jsp";
      if (parentPostID == 0) {
         template = MyUtil.getFormTemplate(currentForumBean.getForumForm());
      }
      session.setAttribute("threadModerator",new Boolean(permission.canModerateThread(forumID)));
      session.setAttribute("formFields",formFields);
      session.setAttribute("mode","output");
      session.setAttribute("forumID",new Integer(forumID));
      %>
      <jsp:include page="<%=template%>"/>
      <%messageInput = ((Boolean)session.getAttribute("messageInput")).booleanValue();
      if (messageInput) {%>
        <hr size="1" noshade>
      <%=MyUtil.filter(postBody, false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
      <% } else { %>
        <br/>
      <% }
      String signature = MyUtil.filter(memberBean.getMemberSignature(), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser);
      if (signature.length() > 0) { %>
        ----------------------------------------<br>
        <%=signature%>
      <%}%>
    </td>
  </tr>
  <tr class="trow1">
    <td>
      <table width="100%" border="0" cellpadding="0" cellspacing="0">
        <tr>
          <td width="100%">
            <%if (memberBean.getMemberYahoo().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://edit.yahoo.com/config/send_webmesg?.target=<%=memberBean.getMemberIcq()%>&amp;.src=pg"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/yim.gif" border="0" alt="<%=memberBean.getMemberYahoo()%>" title="<%=memberBean.getMemberYahoo()%>"></a><%}%>
            <%if (memberBean.getMemberAol().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="aim:goim?screenname=<%=memberBean.getMemberIcq()%>&amp;message=Hello+Are+you+there?"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/aim.gif" border="0" alt="<%=memberBean.getMemberAol()%>" title="<%=memberBean.getMemberAol()%>"></a><%}%>
            <%if (memberBean.getMemberIcq().length() > 0) {%>&nbsp;&nbsp;&nbsp;<a href="http://wwp.icq.com/scripts/search.dll?to=<%=memberBean.getMemberIcq()%>"><img src="http://web.icq.com/whitepages/online?icq=<%=memberBean.getMemberIcq()%>&img=5" border="0" alt="<%=memberBean.getMemberIcq()%>" title="<%=memberBean.getMemberIcq()%>"></a><%}%>
            <%if ((memberBean.getMemberHomepage().length() > 0) && (memberBean.getMemberHomepage().equals("http://")==false)) {%>&nbsp;&nbsp;&nbsp;<a href="<%=memberBean.getMemberHomepage_http()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/www.gif" border="0" alt="<%=memberBean.getMemberHomepage()%>" title="<%=memberBean.getMemberHomepage()%>"></a><%}%>
            &nbsp;&nbsp;&nbsp;<a href="mailto:<%=memberBean.getMemberEmail()%>"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/email.gif" border="0" alt="<%=memberBean.getMemberEmail()%>" title="<%=memberBean.getMemberEmail()%>"></a>
          </td>
          <td nowrap>
            <%--
            <img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/threat.gif" border="0" alt="[mvnforum.user.viewthread.report]" title="[mvnforum.user.viewthread.report]">
            --%>
            &nbsp;<a href="#"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/icon/up.gif" border="0" alt="[mvnforum.user.viewthread.go_top]" title="[mvnforum.user.viewthread.go_top]"></a>&nbsp;
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
<br/>
<%} // isPreviewing%>

<%if (action.equals("addnew")) {%>
<form action="addpostprocess" method="post" name="mvnform">
<input type="hidden" name="forum" value="<%=ParamUtil.getParameter(request, "forum")%>">
<input type="hidden" name="parent" value="<%=parentPostID%>">
<%} else {//update%>
<form action="updatepost" method="post" name="mvnform">
<input type="hidden" name="post" value="<%=postToEdit.getPostID()%>">
<input type="hidden" name="parent" value="<%=parentPostID%>">
<input type="hidden" name="offset" value="<%=ParamUtil.getParameter(request, "offset")%>">
<%}%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2"><%=fullmode%></td>
  </tr>
  <tr class="trow1">
    <td width="170" nowrap><span class="requiredfield">*</span> [mvnforum.user.addpost.topic]</td>
    <td><input type="text" name="PostTopic" value="<%=postTopic%>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
  </tr>
  <input type="hidden" name="FormFields" value="<%=formFields%>">
<%
boolean messageInput = true;
String template = "/mvnplugin/mvnforum/template/Post.jsp";
if (parentPostID == 0) {
    template = MyUtil.getFormTemplate(currentForumBean.getForumForm());
}
session.setAttribute("threadModerator",new Boolean(permission.canModerateThread(forumID)));
session.setAttribute("formFields",formFields);
session.setAttribute("mode","input");
session.setAttribute("forumID",new Integer(forumID));
session.setAttribute("postBean",postToEdit);
session.setAttribute("localeName",onlineUser);
%>
<jsp:include page="<%=template%>"/>
<%messageInput = ((Boolean)session.getAttribute("messageInput")).booleanValue();
if (messageInput) {%>
  <tr class="trow2">
    <td valign="top" nowrap>
      [mvnforum.user.addpost.format]<br>
      <input onmouseover="stat('norm')" title="[mvnforum.user.addpost.bubblehelp.normalmode]" accessKey=n onclick=setmode(this.value) type=radio checked value=0 name=mode class="noborder"> [mvnforum.user.addpost.normal_mode]<br>
      <input onmouseover="stat('enha')" title="[mvnforum.user.addpost.bubblehelp.enhmode]" accessKey=e onclick=setmode(this.value) type=radio value=1 name=mode class="noborder"> [mvnforum.user.addpost.enhanced_mode]
    </td>
    <td>
      <table cellspacing="0" cellpadding="0" border="0">
        <tr>
          <td nowrap>
            <input class="liteoption" style="font-weight: bold;" onmouseover="stat('b')" title="[mvnforum.user.addpost.bubblehelp.boldbtn]" accessKey=[mvnforum.user.addpost.button.accesskey.typeface.bold] onclick="mvncode(this.form,'b','')" type=button value=" [mvnforum.user.addpost.button.keycaps.typeface.bold] ">
            <input class="liteoption" style="font-style: italic;" onmouseover="stat('i')" title="[mvnforum.user.addpost.bubblehelp.italicbtn]" accessKey=[mvnforum.user.addpost.button.accesskey.typeface.italic] onclick="mvncode(this.form,'i','')" type=button value=" [mvnforum.user.addpost.button.keycaps.typeface.italic] ">
            <input class="liteoption" style="text-decoration: underline;" onmouseover="stat('u')" title="[mvnforum.user.addpost.bubblehelp.underlbtn]" accessKey=[mvnforum.user.addpost.button.accesskey.typeface.underline] onclick="mvncode(this.form,'u','')" type=button value=" [mvnforum.user.addpost.button.keycaps.typeface.underline] ">
            <input class="liteoption" style="text-decoration: line-through;" onmouseover="stat('s')" title="[mvnforum.user.addpost.bubblehelp.strikebtn]" accessKey=[mvnforum.user.addpost.button.accesskey.typeface.strike] onclick="mvncode(this.form,'s','')" type=button value=" [mvnforum.user.addpost.button.keycaps.typeface.strike] ">&nbsp;
            <select id="sizeselect" onmouseover="stat('size')" onchange="fontformat(this.form,this.options[this.selectedIndex].value,this.options[this.selectedIndex].text,'size')">
              <option value="0" selected>[mvnforum.user.addpost.dropdown.fontsize.title]</option>
              <option value="1">[mvnforum.user.addpost.dropdown.fontsize.small]</option>
              <option value="3">[mvnforum.user.addpost.dropdown.fontsize.large]</option>
              <option value="4">[mvnforum.user.addpost.dropdown.fontsize.huge]</option>
            </select>
            <select id="fontselect" onchange="fontformat(this.form,this.options[this.selectedIndex].value,this.options[this.selectedIndex].text,'font')" onMouseOver="stat('font')">
              <option value="0" selected>[mvnforum.user.addpost.dropdown.fonttype.title]</option>
              <option value="arial">Arial</option>
              <option value="times new roman">Times</option>
              <option value="courier new">Courier</option>
              <option value="century gothic">Century</option>
            </select>
            <select id="colorselect" onmouseover="stat('color')" onchange="fontformat(this.form,this.options[this.selectedIndex].value,this.options[this.selectedIndex].text,'color')">
              <option value="0" selected>[mvnforum.user.addpost.dropdown.textcolor.title]</option>
              <option style="COLOR: skyblue" value="skyblue">[mvnforum.user.addpost.dropdown.textcolor.skyblue]</option>
              <option style="COLOR: royalblue" value="royalblue">[mvnforum.user.addpost.dropdown.textcolor.royalblue]</option>
              <option style="COLOR: blue" value="blue">[mvnforum.user.addpost.dropdown.textcolor.blue]</option>
              <option style="COLOR: darkblue" value="darkblue">[mvnforum.user.addpost.dropdown.textcolor.darkblue]</option>
              <option style="COLOR: orange" value="orange">[mvnforum.user.addpost.dropdown.textcolor.orange]</option>
              <option style="COLOR: orangered" value="orangered">[mvnforum.user.addpost.dropdown.textcolor.orangered]</option>
              <option style="COLOR: crimson" value="crimson">[mvnforum.user.addpost.dropdown.textcolor.crimson]</option>
              <option style="COLOR: red" value="red">[mvnforum.user.addpost.dropdown.textcolor.red]</option>
              <option style="COLOR: firebrick" value="firebrick">[mvnforum.user.addpost.dropdown.textcolor.firebrick]</option>
              <option style="COLOR: darkred" value="darkred">[mvnforum.user.addpost.dropdown.textcolor.darkred]</option>
              <option style="COLOR: green" value="green">[mvnforum.user.addpost.dropdown.textcolor.green]</option>
              <option style="COLOR: limegreen" value="limegreen">[mvnforum.user.addpost.dropdown.textcolor.limegreen]</option>
              <option style="COLOR: seagreen" value="seagreen">[mvnforum.user.addpost.dropdown.textcolor.seagreen]</option>
              <option style="COLOR: deeppink" value="deeppink">[mvnforum.user.addpost.dropdown.textcolor.deeppink]</option>
              <option style="COLOR: tomato" value="tomato">[mvnforum.user.addpost.dropdown.textcolor.tomato]</option>
              <option style="COLOR: coral" value="coral">[mvnforum.user.addpost.dropdown.textcolor.coral]</option>
              <option style="COLOR: purple" value="purple">[mvnforum.user.addpost.dropdown.textcolor.purple]</option>
              <option style="COLOR: indigo" value="indigo">[mvnforum.user.addpost.dropdown.textcolor.indigo]</option>
              <option style="COLOR: burlywood" value="burlywood">[mvnforum.user.addpost.dropdown.textcolor.burlywood]</option>
              <option style="COLOR: sandybrown" value="sandybrown">[mvnforum.user.addpost.dropdown.textcolor.sandybrown]</option>
              <option style="COLOR: sienna" value="sienna">[mvnforum.user.addpost.dropdown.textcolor.sienna]</option>
              <option style="COLOR: chocolate" value="chocolate">[mvnforum.user.addpost.dropdown.textcolor.chocolate]</option>
              <option style="COLOR: teal" value="teal">[mvnforum.user.addpost.dropdown.textcolor.teal]</option>
              <option style="COLOR: silver" value="silver">[mvnforum.user.addpost.dropdown.textcolor.silver]</option>
            </select>
            <br/>
            <input class="liteoption" onmouseover="stat('url')" title="[mvnforum.user.addpost.bubblehelp.hyperlinkbtn]" onclick="namedlink(this.form,'url')" type=button value="[mvnforum.user.addpost.button.keycaps.hyperlink]">
            <input class="liteoption" onmouseover="stat('email')" title="[mvnforum.user.addpost.bubblehelp.emailbtn]" onclick="namedlink(this.form,'email')" type=button value="[mvnforum.user.addpost.button.keycaps.email]">
            <input class="liteoption" onmouseover="stat('img')" title="[mvnforum.user.addpost.bubblehelp.imagebtn]" onclick="mvncode(this.form,'img','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.image]"> &nbsp;
            <input class="liteoption" onmouseover="stat('wmv')" title="[mvnforum.user.addpost.bubblehelp.videobtn]" onclick="mvncode(this.form,'wmv','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.video]"> &nbsp;
            <input class="liteoption" onmouseover="stat('swf')" title="[mvnforum.user.addpost.bubblehelp.flashbtn]" onclick="mvncode(this.form,'swf','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.flash]"> &nbsp;
            <input class="liteoption" onmouseover="stat('mp4')" title="[mvnforum.user.addpost.bubblehelp.mp4btn]" onclick="mvncode(this.form,'mp4','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.mp4]"> &nbsp;
            <input class="liteoption" onmouseover="stat('v3d')" title="[mvnforum.user.addpost.bubblehelp.v3dbtn]" onclick="mvncode(this.form,'v3d','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.v3d]"> &nbsp;
            <input class="liteoption" onmouseover="stat('i3d')" title="[mvnforum.user.addpost.bubblehelp.i3dbtn]" onclick="mvncode(this.form,'i3d','http://')" type=button value="[mvnforum.user.addpost.button.keycaps.i3d]"> &nbsp;
            <input class="liteoption" onmouseover="stat('code')" title="[mvnforum.user.addpost.bubblehelp.codebtn]" onclick="mvncode(this.form,'code','')" type=button value="[mvnforum.user.addpost.button.keycaps.code]">
            <input class="liteoption" onmouseover="stat('list')" title="[mvnforum.user.addpost.bubblehelp.orderlistbtn]" onclick=dolist(this.form) type=button value="[mvnforum.user.addpost.button.keycaps.orderlist]">
            <input class="liteoption" onmouseover="stat('quote')" title="[mvnforum.user.addpost.bubblehelp.quotebtn]" onclick="mvncode(this.form,'quote','')" type=button value="[mvnforum.user.addpost.button.keycaps.quote]">
            <br>
            <input type="text" name="status" value="[mvnforum.user.addpost.js.message.start]" size="70" class="liteoption" style="FONT-SIZE: 7pt">
          </td>
          <td>&nbsp;</td>
          <td class="messageText">
            <input class="liteoption" onmouseover="stat('closecurrent')" title="[mvnforum.user.addpost.bubblehelp.tagclosebtn]" style="FONT-WEIGHT: bold; COLOR: red" accessKey=[mvnforum.user.addpost.button.accesskey.tagclose] onclick=closetag(this.form) type=button value=" x "> [mvnforum.user.addpost.tagclosebtn.text]<br>
            <input class="liteoption" onmouseover="stat('closeall')" title="[mvnforum.user.addpost.bubblehelp.tagcloseallbtn]" style="FONT-WEIGHT: bold; COLOR: red" accessKey=[mvnforum.user.addpost.button.accesskey.tagcloseall] onclick=closeall(this.form) type=button value=" x "> [mvnforum.user.addpost.tagcloseallbtn.text]
          </td>
        </tr>
      </table>
    </td>
  </tr>

  <tr class="trow1">
    <td valign="top" nowrap>
      <span class="requiredfield">*</span> [mvnforum.user.addpost.message_body]
      <% if (MVNForumConfig.getEnableEmoticon()) { %>
      <table border="0" cellspacing="1" cellpadding="3" align="center" class="smilieTable">
        <tr>
          <td colspan="3" align="center" bgcolor="#F5F5F5" style="BORDER-RIGHT: 1px inset; BORDER-TOP: 1px inset; BORDER-LEFT: 1px inset; BORDER-BOTTOM: 1px inset">
            <span class="messageTextBold">[mvnforum.user.addpost.smilies]</span>
          </td>
        </tr>
        <tr align="middle">
          <td><a href="javascript:smilie('[:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/smile.gif" alt="smile" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[:(]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/sad.gif" alt="sad" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[:D]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/biggrin.gif" alt="big grin" border="0"></a>&nbsp;</td>
        </tr>
        <tr align="middle">
          <td><a href="javascript:smilie('[:))]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/laughing.gif" alt="laughing" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[:((]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/crying.gif" alt="crying" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[;)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/wink.gif" alt="wink" border="0"></a>&nbsp;</td>
        </tr>
        <tr align="middle">
          <td><a href="javascript:smilie('[:&quot;&gt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/blushing.gif" alt="blushing" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[:p]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/tongue.gif" alt="tongue" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[B-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/cool.gif" alt="cool" border="0"></a>&nbsp;</td>
        </tr>
        <tr align="middle">
          <td><a href="javascript:smilie('[:x]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/love.gif" alt="love struck" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[:-/]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/confused.gif" alt="confused" border="0"></a>&nbsp;</td>
          <td><a href="javascript:smilie('[&gt;:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/devilish.gif" alt="devilish" border="0"></a>&nbsp;</td>
        </tr>
        <tr>
          <td colspan="3" align="center" bgcolor="#F5F5F5" style="BORDER-RIGHT: 1px inset; BORDER-TOP: 1px inset; BORDER-LEFT: 1px inset; BORDER-BOTTOM: 1px inset">
            <span class="messageText">[mvnforum.user.addpost.smilies_showing]</span>
            <table>
              <tr id="showlink">
                <td align="center"><a href="javascript:showMoreEmotion()" class="messageTextBold">[mvnforum.user.addpost.show_more]</a></td>
              </tr>
              <tr id="hidelink" style="display: none;">
                <td align="center"><a href="javascript:hideMoreEmotion()" class="messageTextBold">[mvnforum.user.addpost.hide_more]</a></td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
      <% }//enable emoticon %>
    </td>
    <td><textarea cols="128" rows="15" name="message" tabindex="2" onkeyup="initTyper(this);storeCaret(this);" onselect="storeCaret(this);" onclick="storeCaret(this);" onmouseup="storeCaret(this);" onchange="storeCaret(this);"><%=postBody%></textarea></td>
  </tr>

  <% if (MVNForumConfig.getEnableEmoticon()) { %>
  <tr class="trow1" id="MoreEmotion" style="display: none;">
    <td colspan="2">
      <table width="100%">
        <tr>
          <td width="60%">
            <table border="0" cellspacing="1" cellpadding="3" align="center" bgcolor="#FFFFFF" class="smilieTable">
              <tr>
                <td colspan="9" align="center" bgcolor="#F5F5F5" style="BORDER-RIGHT: 1px inset; BORDER-TOP: 1px inset; BORDER-LEFT: 1px inset; BORDER-BOTTOM: 1px inset">
                  <span class="messageTextBold">[mvnforum.user.addpost.standard_smilies]</span>
                </td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/smile.gif" alt="smile" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:(]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/sad.gif" alt="sad" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[;)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/wink.gif" alt="wink" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:D]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/biggrin.gif" alt="big grin" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[;;)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/batting_eyelashes.gif" alt="batting eyelashes" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-/]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/confused.gif" alt="confused" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:x]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/love.gif" alt="love struck" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:&quot;&gt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/blushing.gif" alt="blushing" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:p]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/tongue.gif" alt="tongue" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[:*]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/kiss.gif" alt="kiss" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:O]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/shock.gif" alt="shock" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[X-(]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/angry.gif" alt="angry" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:&gt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/smug.gif" alt="smug" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[B-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/cool.gif" alt="cool" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-s]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/worried.gif" alt="worried" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[&gt;:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/devilish.gif" alt="devilish" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:((]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/crying.gif" alt="crying" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:))]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/laughing.gif" alt="laughing" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[:|]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/straight_face.gif" alt="straight face" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[/:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/raised_eyebrow.gif" alt="raised eyebrow" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[O:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/angel.gif" alt="angel" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-B]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/nerd.gif" alt="nerd" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[=;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/talk_to_the_hand.gif" alt="talk to the hand" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[I-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/sleep.gif" alt="sleep" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[8-|]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/rolling_eyes.gif" alt="rolling eyes" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-&]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/sick.gif" alt="sick" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-$]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/shhh.gif" alt="shhh" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[[-(]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/not_talking.gif" alt="not talking" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:o)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/clown.gif" alt="clown" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[8-}]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/silly.gif" alt="silly" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[(:|]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/tired.gif" alt="tired" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[=P~]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/drooling.gif" alt="drooling" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-?]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/thinking.gif" alt="thinking" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[#-o]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/d_oh.gif" alt="d oh" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[=D&gt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/applause.gif" alt="applause" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[&gt;:D&lt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/hugs.gif" alt="hugs" border="0"></a>&nbsp;</td>
              </tr>
            </table>
          </td>
          <td>
            <table border="0" cellspacing="1" cellpadding="3" align="center" bgcolor="#FFFFFF" class="smilieTable">
              <tr>
                <td colspan="6" align="center" bgcolor="#F5F5F5" style="BORDER-RIGHT: 1px inset; BORDER-TOP: 1px inset; BORDER-LEFT: 1px inset; BORDER-BOTTOM: 1px inset">
                  <span class="messageTextBold">[mvnforum.user.addpost.hidden_smilies]</span>
                </td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[:@)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/pig.gif" alt="pig" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[3:-O]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/cow.gif" alt="cow" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:(|)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/monkey.gif" alt="monkey" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[~:&gt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/chicken.gif" alt="chicken" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[@};-]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/rose.gif" alt="rose" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[%%-]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/good_luck.gif" alt="good luck" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[**==]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/flag.gif" alt="flag" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[(~~)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/pumpkin.gif" alt="pumpkin" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[~o)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/coffee.gif" alt="coffee" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[*-:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/idea.gif" alt="idea" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[8-X]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/skull.gif" alt="skull" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[=:)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/alien_1.gif" alt="alien 1" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[&gt;-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/alien_2.gif" alt="alien 2" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:-L]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/frustrated.gif" alt="frustrated" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[&lt;):)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/cowboy.gif" alt="cowboy" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[[-o&lt;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/praying.gif" alt="praying" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[@-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/hypnotized.gif" alt="hypnotized" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[$-)]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/money_eyes.gif" alt="money eyes" border="0"></a>&nbsp;</td>
              </tr>
              <tr align="middle">
                <td><a href="javascript:smilie('[:-&quot;]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/whistling.gif" alt="whistling" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:^o]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/liar.gif" alt="liar" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[b-(]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/beat_up.gif" alt="beat up" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[:)&gt;-]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/peace.gif" alt="peace" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[[-X]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/shame_on_you.gif" alt="shame on you" border="0"></a>&nbsp;</td>
                <td><a href="javascript:smilie('[\\:D/]')"><img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/dancing.gif" alt="dancing" border="0"></a>&nbsp;</td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
    </td>
  </tr>
  <% }//enable emoticon %>

  <% if (MVNForumConfig.getEnableEmoticon()) { %>
  <tr class="trow2">
    <td valign="top" nowrap>[mvnforum.user.addpost.post_icons]</td>
    <td>
      <input type="radio" name="PostIcon" id="PostIcon1" value="[:)]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/smile.gif" alt="smile" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon2" value="[:(]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/sad.gif" alt="sad" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon3" value="[:D]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/biggrin.gif" alt="big grin" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon4" value="[=D&gt;]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/applause.gif" alt="applause" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon5" value="[B-)]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/cool.gif" alt="cool" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon6" value="[@};-]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/rose.gif" alt="rose" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <br/>
      <input type="radio" name="PostIcon" id="PostIcon7" value="[:-/]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/confused.gif" alt="confused" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon8" value="[:x]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/love.gif" alt="love struck" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon9" value="[:p]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/tongue.gif" alt="tongue" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon10" value="[:O]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/shock.gif" alt="shock" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon11" value="[X-(]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/angry.gif" alt="angry" border="0" align="center">&nbsp;&nbsp;&nbsp;
      <input type="radio" name="PostIcon" id="PostIcon12" value="[&gt;:)]" class="noborder">&nbsp;<img src="<%=contextPath%>/mvnplugin/mvnforum/images/emotion/devilish.gif" alt="devilish" border="0" align="center">&nbsp;&nbsp;&nbsp;<br>
      <input type="radio" name="PostIcon" value="" checked class="noborder"> &#91; [mvnforum.user.addpost.use_none] ]
      <script language="JavaScript">
      checkPostIcon();
      </script>
    </td>
  </tr>
  <% }//enable emoticon %>
<%} else {%>
  <input type="hidden" name="message" value="-">
<%}%>


<% //@todo: put MVNForumConfig.getEnableFavoriteThread() instead of true-s in next TR
   if ( (MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID)) ||
        ( onlineUser.isMember() && ((MVNForumConfig.getEnableWatch() && permission.canAddPoll(forumID)) || true) )
      ) {
     /* can add attachment, and/or watch and/or favorite-thread*/ %>
  <tr class="trow1">
    <td valign="top">[mvnforum.user.addpost.option]</td>
    <td valign="top">
      <% if (MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID)) { %>
      <input type="checkbox" name="AttachMore" value="yes" class="noborder" <%if(attachMore){%>checked<%}%> > [mvnforum.user.addattachment.attach_more]<br/>
      <% } %>
      <% if (true) { %>
      <input type="checkbox" name="AddFavoriteParentThread" value="yes" class="noborder" <%if(addFavoriteThread){%>checked<%}%> > [mvnforum.user.viewthread.link.add_favorite_thread]
      <%-- if (!permission.isActivated()) {
           @todo: add a comment that user must activate his email first
           a class="command" href="sendactivationcode" [mvnforum.user.myprofile.link.activate] /a
           } --%>
      <br/>
      <% } %>
      <% if (MVNForumConfig.getEnableWatch() && (permission.canAddPoll(forumID) || permission.canAdminSystem()) && permission.isActivated()) { %>
      <input type="checkbox" name="AddWatchParentThread" value="yes" class="noborder" <%if(addWatchThread){%>checked<%}%> > [mvnforum.user.viewthread.link.watch_this_thread]<br/>
      <% } %>
      <% if (MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID) && parentPostID == 0 && currentForumBean.getForumType() == ForumBean.FORUM_TYPE_COMPETITION) { %>
      <input type="checkbox" name="VoteThread" value="yes" class="noborder" <%if(voteThread){%>checked<%}%> > [mvnforum.user.viewthread.vote]<br/>
      <% } %>
      <% if (MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID) && parentPostID == 0) { %>
      <input type="checkbox" name="TitleThread" value="yes" class="noborder" <%if(titleThread){%>checked<%}%> > [mvnforum.user.viewthread.titlethread]
      <% } %>
      <% if (MVNForumConfig.getEnableAttachment() && permission.canAddAttachment(forumID) && parentPostID == 0) { %>
      <input type="checkbox" name="ListThread" value="yes" class="noborder" <%if(listThread){%>checked<%}%> > [mvnforum.user.viewthread.listthread]
      <% } %>
    </td>
  </tr>
<% } %>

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
      <input type="hidden" name="preview" value="">
      <input type="button" name="previewbutton" value="[mvnforum.common.button.preview]" onclick="javascript:PreviewForm()" class="liteoption">
      <input type="button" name="submitbutton" value="<%=mode%>" onclick="javascript:SubmitForm()" class="mainoption">
      <input type="reset" value="[mvnforum.common.button.reset]" class="liteoption">
    </td>
  </tr>
</table>
</form>
<br/>

<%
if (action.equals("addnew") && (parentPostID != 0) ) {
%>
<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2"><%=fullmode%></td>
  </tr>
  <tr class="trow1">
    <td width="20%" valign="top">
      <a href="viewmember?memberid=<%=parentPostBean.getMemberID()%>" class="memberName"><%=parentPostBean.getMemberName()%></a><br/>
      [mvnforum.user.addpost.post_on]: <%=onlineUser.getGMTTimestampFormat(parentPostBean.getPostCreationDate())%>
    </td>
    <td>
    <b><%=MyUtil.filter(MyUtil.filterTopic(parentPostBean,onlineUser), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%></b>
    <br>
    <%=MyUtil.filter(MyUtil.filterTopic(parentPostBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
  </tr>
</table>
<br/>

<table class="tborder" width="95%" cellspacing="1" cellpadding="3" align="center">
  <tr class="theader">
    <td colspan="2" align="center">[mvnforum.user.addpost.last_posts_desc]</td>
  </tr>
<%
  Collection postBeans = (Collection)request.getAttribute("PostBeans");
  int odd = 0;
  for (Iterator iterator = postBeans.iterator(); iterator.hasNext(); ) {
      odd = (odd+1)%2;
      PostBean postBean = (PostBean)iterator.next();
%>
      <%if (odd == 0) {%>
  <tr class="trow1">
      <%} else {%>
  <tr class="trow2">
      <%}%>
    <td width="20%" valign="top">
      <a href="viewmember?memberid=<%=postBean.getMemberID()%>" class="memberName"><%=postBean.getMemberName()%></a><br/>
      [mvnforum.user.addpost.post_on]: <%=onlineUser.getGMTTimestampFormat(postBean.getPostCreationDate())%>
    </td>
    <td>
      <b>
      <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%>
      </b><br/>
      <%=MyUtil.filter(MyUtil.filterTopic(postBean,onlineUser), false/*html*/, true/*emotion*/, true/*mvnCode*/, true/*newLine*/, true/*URL*/,onlineUser)%>
    </td>
  </tr>
<%
  }//for
%>
</table>
<%
}// if reply to a topic, not new thread
%>

<br/>
<%@ include file="footer.jsp"%>
</body>
</html>
