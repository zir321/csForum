<%@ page import="com.mvnforum.MyUtil"%>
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
<td width="170" nowrap> <%=txtAddress1%>:</td>
<td><input type="text" name="Address1" value="<%=MyUtil.getFormField(formFields,"Address1") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress2%>:</td>
<td><input type="text" name="Address2" value="<%=MyUtil.getFormField(formFields,"Address2") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress3%>:</td>
<td><input type="text" name="Address3" value="<%=MyUtil.getFormField(formFields,"Address3") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress4%>:</td>
<td><input type="text" name="Address4" value="<%=MyUtil.getFormField(formFields,"Address4") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "Priorität")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ')
    + "&" + "Address1=" + document.mvnform.Address1.value.replace('&',' ')
    + "&" + "Address2=" + document.mvnform.Address2.value.replace('&',' ')
    + "&" + "Address3=" + document.mvnform.Address3.value.replace('&',' ')
    + "&" + "Address4=" + document.mvnform.Address4.value.replace('&',' ');
  return true;
}
</script>

    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtReferences%>: <%=MyUtil.getFormField(formFields,"References") %><BR>
<%=txtAddress1%>: <%=MyUtil.getFormField(formFields,"Address1") %><BR>
<%=txtAddress2%>: <%=MyUtil.getFormField(formFields,"Address2") %><BR>
<%=txtAddress3%>: <%=MyUtil.getFormField(formFields,"Address3") %><BR>
<%=txtAddress4%>: <%=MyUtil.getFormField(formFields,"Address4") %>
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
<td width="170" nowrap> <%=txtAddress1%>:</td>
<td><input type="text" name="Address1" value="<%=MyUtil.getFormField(formFields,"Address1") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress2%>:</td>
<td><input type="text" name="Address2" value="<%=MyUtil.getFormField(formFields,"Address2") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress3%>:</td>
<td><input type="text" name="Address3" value="<%=MyUtil.getFormField(formFields,"Address3") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress4%>:</td>
<td><input type="text" name="Address4" value="<%=MyUtil.getFormField(formFields,"Address4") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ')
    + "&" + "Address1=" + document.mvnform.Address1.value.replace('&',' ')
    + "&" + "Address2=" + document.mvnform.Address2.value.replace('&',' ')
    + "&" + "Address3=" + document.mvnform.Address3.value.replace('&',' ')
    + "&" + "Address4=" + document.mvnform.Address4.value.replace('&',' ');
  return true;
}
</script>
    <%}
   /* User is not Moderator */
   } else {
    if (mode.equals("input")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress1%>:</td>
<td><input type="text" name="Address1" value="<%=MyUtil.getFormField(formFields,"Address1") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress2%>:</td>
<td><input type="text" name="Address2" value="<%=MyUtil.getFormField(formFields,"Address2") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress3%>:</td>
<td><input type="text" name="Address3" value="<%=MyUtil.getFormField(formFields,"Address3") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress4%>:</td>
<td><input type="text" name="Address4" value="<%=MyUtil.getFormField(formFields,"Address4") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Address1=" + document.mvnform.Address1.value.replace('&',' ')
    + "&" + "Address2=" + document.mvnform.Address2.value.replace('&',' ')
    + "&" + "Address3=" + document.mvnform.Address3.value.replace('&',' ')
    + "&" + "Address4=" + document.mvnform.Address4.value.replace('&',' ');
  return true;
}
</script>

    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtAddress1%>: <%=MyUtil.getFormField(formFields,"Address1") %><BR>
<%=txtAddress2%>: <%=MyUtil.getFormField(formFields,"Address2") %><BR>
<%=txtAddress3%>: <%=MyUtil.getFormField(formFields,"Address3") %><BR>
<%=txtAddress4%>: <%=MyUtil.getFormField(formFields,"Address4") %>
    <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress1%>:</td>
<td><input type="text" name="Address1" value="<%=MyUtil.getFormField(formFields,"Address1") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress2%>:</td>
<td><input type="text" name="Address2" value="<%=MyUtil.getFormField(formFields,"Address2") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress3%>:</td>
<td><input type="text" name="Address3" value="<%=MyUtil.getFormField(formFields,"Address3") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtAddress4%>:</td>
<td><input type="text" name="Address4" value="<%=MyUtil.getFormField(formFields,"Address4") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Address1=" + document.mvnform.Address1.value.replace('&',' ')
    + "&" + "Address2=" + document.mvnform.Address2.value.replace('&',' ')
    + "&" + "Address3=" + document.mvnform.Address3.value.replace('&',' ')
    + "&" + "Address4=" + document.mvnform.Address4.value.replace('&',' ');
  return true;
}
</script>
    <%}
  }%>