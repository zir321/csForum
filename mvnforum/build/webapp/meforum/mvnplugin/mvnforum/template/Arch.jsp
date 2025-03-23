<%@ page import="com.mvnforum.MyUtil"%>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
  String formFields = "";
  formFields = (String)session.getAttribute("formFields");
  String mode = (String)session.getAttribute("mode");
  Boolean threadModerator = (Boolean)session.getAttribute("threadModerator");
  session.setAttribute("messageInput",new Boolean(true));

  if (mode.equals("input")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Keywords=" + document.mvnform.Keywords.value.replace('&',' ');
  return true;
}
</script>

  <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %>
  <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Keywords=" + document.mvnform.Keywords.value.replace('&',' ');
  return true;
}
</script>
  <%}%>
