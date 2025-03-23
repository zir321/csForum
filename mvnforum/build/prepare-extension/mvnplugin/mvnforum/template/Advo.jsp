<%@ page import="com.mvnforum.MyUtil,
                 com.mvnforum.db.PostBean"%>
<%@ page import="java.util.Iterator" %>
<%@ page import="com.mvnforum.db.MemberBean" %>
<%@ page import="java.util.Collection" %>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
  String formFields = "";
  formFields = (String)session.getAttribute("formFields");
  String mode = (String)session.getAttribute("mode");
  int forumID = ((Integer)session.getAttribute("forumID")).intValue();
  Boolean threadModerator = (Boolean)session.getAttribute("threadModerator");
  session.setAttribute("messageInput",new Boolean(true));

  /* User is Moderator */
  if (threadModerator.booleanValue()) {
    if (mode.equals("input")) {%>
<tr class="trow1">
  <td valign="top"><%=txtTopicDesc%>:</td>
  <td><textarea cols="70" rows="10" name="TopicDesc" onkeyup="initTyper(this);"><%=MyUtil.getFormField(formFields,"TopicDesc") %></textarea></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtPriority%>:</td>
<td><input type="text" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtReferences%>:</td>
<td><input type="text" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td><span class="requiredfield">*</span> <%=txtClient%>:</td>
<td>
  <select name="Client" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext();) {
      MemberBean memberBean = (MemberBean) iterator.next();
      if (MyUtil.getFormField(formFields, "Client").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
   </select>
</td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "Priorität")) return false;
  if (isBlank(document.mvnform.Client, "<%=txtClient%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value + "&" + "TopicDesc=" + document.mvnform.TopicDesc.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Client=" + document.mvnform.Client.value.replace('&',' ');
  return true;
}
</script>

    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtReferences%>: <%=MyUtil.getFormField(formFields,"References") %><BR>
<%=txtClient%>: <a href="viewmember?member=<%=MyUtil.getFormField(formFields,"Client") %>" class="memberName"><%=MyUtil.getFormField(formFields,"Client") %></a>
    <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtPriority%>:</td>
<td><input type="text" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtReferences%>:</td>
<td><input type="text" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td> <%=txtClient%>:</td>
<td>
  <select name="Client" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
        MemberBean memberBean = (MemberBean)iterator.next();
        if (MyUtil.getFormField(formFields,"Client").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
   </select>
</td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "TopicDesc=" + document.mvnform.TopicDesc.value + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Client=" + document.mvnform.Client.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>