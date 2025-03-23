<%@ page import="com.mvnforum.MyUtil,
                 com.mvnforum.db.PostBean"%>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
  String formFields = "";
  formFields = (String)session.getAttribute("formFields");
  String mode = (String)session.getAttribute("mode");
  Boolean threadModerator = (Boolean)session.getAttribute("threadModerator");
  session.setAttribute("messageInput",new Boolean(true));

  /* User is Moderator */
  if (threadModerator.booleanValue()) {
    if (mode.equals("input")) {%>
<tr class="trow1">
  <td valign="top"><%=txtTopicDesc%>:</td>
  <td><textarea cols="70" rows="10" name="TopicDesc" onkeyup="initTyper(this);"><%=MyUtil.getFormField(formFields,"TopicDesc") %></textarea></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "TopicDesc=" + document.mvnform.TopicDesc.value.replace('&',' ');
  return true;
}
</script>

    <%} else if (mode.equals("output")) {%>
    <%} else if (mode.equals("search")) {%>
    <%}%>
  <%}%>