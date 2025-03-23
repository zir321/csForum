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
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtInterface%>:</td>
<td><input type="text" name="Interface" value="<%=MyUtil.getFormField(formFields,"Interface") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateWV%>:</td>
<td><input type="text" name="DateWV" value="<%=MyUtil.getFormField(formFields,"DateWV") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateDone%>:</td>
<td><input type="text" name="DateDone" value="<%=MyUtil.getFormField(formFields,"DateDone") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.Targets, "<%=txtTargets%>")) return false;
  if (isBlank(document.mvnform.Result, "<%=txtResult%>")) return false;
  if (isBlank(document.mvnform.Interface, "<%=txtInterface%>")) return false;
  if (isBlank(document.mvnform.Activities, "<%=txtActivities%>")) return false;
  if (isBlank(document.mvnform.Resources, "<%=txtResources%>")) return false;
  if (isBlank(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtReferences%>: <%=MyUtil.getFormField(formFields,"References") %><BR>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtInterface%>: <%=MyUtil.getFormField(formFields,"Interface") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtDateDone%>: <%=MyUtil.getFormField(formFields,"DateDone") %>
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
<td width="170" nowrap> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtInterface%>:</td>
<td><input type="text" name="Interface" value="<%=MyUtil.getFormField(formFields,"Interface") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateWV%>:</td>
<td><input type="text" name="DateWV" value="<%=MyUtil.getFormField(formFields,"DateWV") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateDone%>:</td>
<td><input type="text" name="DateDone" value="<%=MyUtil.getFormField(formFields,"DateDone") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ');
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
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtInterface%>:</td>
<td><input type="text" name="Interface" value="<%=MyUtil.getFormField(formFields,"Interface") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateWV%>:</td>
<td><input type="text" name="DateWV" value="<%=MyUtil.getFormField(formFields,"DateWV") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateDone%>:</td>
<td><input type="text" name="DateDone" value="<%=MyUtil.getFormField(formFields,"DateDone") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Targets, "<%=txtTargets%>")) return false;
  if (isBlank(document.mvnform.Result, "<%=txtResult%>")) return false;
  if (isBlank(document.mvnform.Interface, "<%=txtInterface%>")) return false;
  if (isBlank(document.mvnform.Activities, "<%=txtActivities%>")) return false;
  if (isBlank(document.mvnform.Resources, "<%=txtResources%>")) return false;
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
     "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
     "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
     "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
     "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
     "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtInterface%>: <%=MyUtil.getFormField(formFields,"Interface") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtDateDone%>: <%=MyUtil.getFormField(formFields,"DateDone") %>
    <%} else if (mode.equals("search")) {%>
<input type="hidden" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>">
<input type="hidden" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>">
<input type="hidden" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>">
<tr class="trow1">
<td width="170" nowrap> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtInterface%>:</td>
<td><input type="text" name="Interface" value="<%=MyUtil.getFormField(formFields,"Interface") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateWV%>:</td>
<td><input type="text" name="DateWV" value="<%=MyUtil.getFormField(formFields,"DateWV") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateDone%>:</td>
<td><input type="text" name="DateDone" value="<%=MyUtil.getFormField(formFields,"DateDone") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
     "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
     "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
     "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
     "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
     "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>
