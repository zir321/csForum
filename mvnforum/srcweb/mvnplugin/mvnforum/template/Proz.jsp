<%@ page import="com.mvnforum.MyUtil"%>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
  String formFields = "";
  formFields = (String)session.getAttribute("formFields");
  String mode = (String)session.getAttribute("mode");
  Boolean threadModerator = (Boolean)session.getAttribute("threadModerator");
  session.setAttribute("messageInput",new Boolean(false));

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
<td width="170" nowrap> <%=txtPredecessor%>:</td>
<td><input type="text" name="Predecessor" value="<%=MyUtil.getFormField(formFields,"Predecessor") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtSuccessor%>:</td>
<td><input type="text" name="Successor" value="<%=MyUtil.getFormField(formFields,"Successor") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtProcessType%>:</td>
<td><input type="text" name="ProcessType" value="<%=MyUtil.getFormField(formFields,"ProcessType") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtObject%>:</td>
<td><input type="text" name="Object" value="<%=MyUtil.getFormField(formFields,"Object") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.ProcessType, "<%=txtProcessType%>")) return false;
  if (isBlank(document.mvnform.Object, "<%=txtObject%>")) return false;
  if (isBlank(document.mvnform.Resource, "<%=txtResource%>")) return false;
  if (isBlank(document.mvnform.Function, "<%=txtFunction%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtReferences%>: <%=MyUtil.getFormField(formFields,"References") %><BR>
<%=txtPredecessor%>: <%=MyUtil.getFormField(formFields,"Predecessor") %><BR>
<%=txtSuccessor%>: <%=MyUtil.getFormField(formFields,"Successor") %><BR>
<%=txtProcessType%>: <%=MyUtil.getFormField(formFields,"ProcessType") %><BR>
<%=txtObject%>: <%=MyUtil.getFormField(formFields,"Object") %><BR>
<%=txtResource%>: <%=MyUtil.getFormField(formFields,"Resource") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %>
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
<td width="170" nowrap> <%=txtPredecessor%>:</td>
<td><input type="text" name="Predecessor" value="<%=MyUtil.getFormField(formFields,"Predecessor") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtSuccessor%>:</td>
<td><input type="text" name="Successor" value="<%=MyUtil.getFormField(formFields,"Successor") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtProcessType%>:</td>
<td><input type="text" name="ProcessType" value="<%=MyUtil.getFormField(formFields,"ProcessType") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtObject%>:</td>
<td><input type="text" name="Object" value="<%=MyUtil.getFormField(formFields,"Object") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');
  return true;
}
</script>
    <%}

  /* User is not Moderator */
  } else {
    if (mode.equals("input")) {%>
<input type="hidden" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>">
<input type="hidden" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>">
<input type="hidden" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>">
<input type="hidden" name="Predecessor" value="<%=MyUtil.getFormField(formFields,"Predecessor") %>">
<input type="hidden" name="Successor" value="<%=MyUtil.getFormField(formFields,"Successor") %>">
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtProcessType%>:</td>
<td><input type="text" name="ProcessType" value="<%=MyUtil.getFormField(formFields,"ProcessType") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtObject%>:</td>
<td><input type="text" name="Object" value="<%=MyUtil.getFormField(formFields,"Object") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.ProcessType, "<%=txtProcessType%>")) return false;
  if (isBlank(document.mvnform.Object, "<%=txtObject%>")) return false;
  if (isBlank(document.mvnform.Resource, "<%=txtResource%>")) return false;
  if (isBlank(document.mvnform.Function, "<%=txtFunction%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtProcessType%>: <%=MyUtil.getFormField(formFields,"ProcessType") %><BR>
<%=txtObject%>: <%=MyUtil.getFormField(formFields,"Object") %><BR>
<%=txtResource%>: <%=MyUtil.getFormField(formFields,"Resource") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %>
    <%} else if (mode.equals("search")) {%>
<input type="hidden" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>">
<input type="hidden" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>">
<input type="hidden" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>">
<input type="hidden" name="Predecessor" value="<%=MyUtil.getFormField(formFields,"Predecessor") %>">
<input type="hidden" name="Successor" value="<%=MyUtil.getFormField(formFields,"Successor") %>">
<tr class="trow1">
<td width="170" nowrap> <%=txtProcessType%>:</td>
<td><input type="text" name="ProcessType" value="<%=MyUtil.getFormField(formFields,"ProcessType") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtObject%>:</td>
<td><input type="text" name="Object" value="<%=MyUtil.getFormField(formFields,"Object") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>
