<?xml version="1.0" encoding="utf-8" ?>
<%@ page contentType="text/xml;charset=utf-8" %>
<%@ page errorPage="fatalerror.jsp"%>
<%@ page import="java.util.*" %>
<%@ page import="net.myvietnam.mvncore.util.*" %>
<%@ page import="com.mvnforum.db.*" %>
<%@ page import="com.mvnforum.MyUtil" %>
<%@ page import="com.mvnforum.user.UserModuleConfig" %>
<%@ include file="inc_common.jsp"%>
<%
//@todo <image> and <textInput>
Collection threadBeans = (Collection) request.getAttribute("ThreadBeans");
int forumID = ((Integer)request.getAttribute("ForumID")).intValue();
String prefix = ParamUtil.getServer2(request) + contextPath + UserModuleConfig.getUrlPattern();
String logoUrl = ParamUtil.getServer2(request) + contextPath + "/mvnplugin/mvnforum/images" + contextPath +"_logo.gif";

String channelLink = prefix + "/index";
String channelTitle;
String channelDesc;
if (forumID > 0) {
    // Forum specific RSS
    ForumCache forumCache = ForumCache.getInstance();
    String forumName = forumCache.getBean(forumID).getForumName();
    channelTitle = ParamUtil.getServer2(request) + " (Forum: " + forumName + ")";
    channelDesc  = "RSS Feed of " + channelTitle;
} else {
    // global RSS
    channelTitle = ParamUtil.getServer2(request);
    channelDesc  = "RSS Feed of " + channelTitle + " (Global RSS)";
}
%>
<rss version="0.91">
<channel>
  <title><%=channelTitle.replaceAll("& ","&amp; ")%></title>
  <link><%=prefix%>/index</link>
  <description><%=channelDesc.replaceAll("& ","&amp; ")%></description>
  <language>en-us</language>

  <image>
    <title><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%></title>
    <url><%=logoUrl%></url>
    <link><%=prefix%>/index</link>
    <width>141</width>
    <height>50</height>
    <description><%=MyUtil.replaceForumName("[mvnforum.common.forum.title_name]")%> - free open source Jsp/Servlet forum</description>
  </image>

  <textInput>
    <title>Search</title>
    <description>Search all posts</description>
    <name>key</name>
    <link><%=prefix%>/search</link>
  </textInput>
<%
for (Iterator iterator = threadBeans.iterator(); iterator.hasNext(); ) {
  ThreadBean threadBean = (ThreadBean)iterator.next(); %>
  <item>
    <title><%=MyUtil.filter(threadBean.getThreadTopic(), false/*html*/, false/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%></title>
    <link><%=prefix%>/viewthread?thread=<%=threadBean.getThreadID()%></link>
    <description><%=MyUtil.filter(StringUtil.getShorterString(threadBean.getThreadBody(), 400), false/*html*/, false/*emotion*/, false/*mvnCode*/, false/*newLine*/, false/*URL*/,onlineUser)%></description>
  </item>
<% }//for%>
</channel>
</rss>