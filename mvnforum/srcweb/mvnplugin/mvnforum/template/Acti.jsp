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
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtPlaningTime%>:</td>
<td><input type="text" name="PlaningTime" value="<%=MyUtil.getFormField(formFields,"PlaningTime") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDuration%>:</td>
<td><input type="text" name="Duration" value="<%=MyUtil.getFormField(formFields,"Duration") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateStart%>:</td>
<td><input type="text" name="DateStart" value="<%=MyUtil.getFormField(formFields,"DateStart") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateEnd%>:</td>
<td><input type="text" name="DateEnd" value="<%=MyUtil.getFormField(formFields,"DateEnd") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.Result, "<%=txtResult%>")) return false;
  if (isBlank(document.mvnform.Resources, "<%=txtResources%>")) return false;
  if (isBlank(document.mvnform.PlaningTime, "<%=txtPlaningTime%>")) return false;
  if (isBlank(document.mvnform.Duration, "<%=txtDuration%>")) return false;
  if (isBlank(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (isBlank(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" +
    "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" + "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtPlaningTime%>: <%=MyUtil.getFormField(formFields,"PlaningTime") %><BR>
<%=txtDuration%>: <%=MyUtil.getFormField(formFields,"Duration") %><BR>
<%=txtDateStart%>: <%=MyUtil.getFormField(formFields,"DateStart") %><BR>
<%=txtDateEnd%>: <%=MyUtil.getFormField(formFields,"DateEnd") %>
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
<td width="170" nowrap> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtPlaningTime%>:</td>
<td><input type="text" name="PlaningTime" value="<%=MyUtil.getFormField(formFields,"PlaningTime") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDuration%>:</td>
<td><input type="text" name="Duration" value="<%=MyUtil.getFormField(formFields,"Duration") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateStart%>:</td>
<td><input type="text" name="DateStart" value="<%=MyUtil.getFormField(formFields,"DateStart") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateEnd%>:</td>
<td><input type="text" name="DateEnd" value="<%=MyUtil.getFormField(formFields,"DateEnd") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" +
    "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" + "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%}

  /* User is not Moderator */
  } else {
    if (mode.equals("input")) {%>
<input type="hidden" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>">
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtPlaningTime%>:</td>
<td><input type="text" name="PlaningTime" value="<%=MyUtil.getFormField(formFields,"PlaningTime") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDuration%>:</td>
<td><input type="text" name="Duration" value="<%=MyUtil.getFormField(formFields,"Duration") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateStart%>:</td>
<td><input type="text" name="DateStart" value="<%=MyUtil.getFormField(formFields,"DateStart") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateEnd%>:</td>
<td><input type="text" name="DateEnd" value="<%=MyUtil.getFormField(formFields,"DateEnd") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Result, "<%=txtResult%>")) return false;
  if (isBlank(document.mvnform.Resources, "<%=txtResources%>")) return false;
  if (isBlank(document.mvnform.PlaningTime, "<%=txtPlaningTime%>")) return false;
  if (isBlank(document.mvnform.Duration, "<%=txtDuration%>")) return false;
  if (isBlank(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (isBlank(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" +
    "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" + "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtPlaningTime%>: <%=MyUtil.getFormField(formFields,"PlaningTime") %><BR>
<%=txtDuration%>: <%=MyUtil.getFormField(formFields,"Duration") %><BR>
<%=txtDateStart%>: <%=MyUtil.getFormField(formFields,"DateStart") %><BR>
<%=txtDateEnd%>: <%=MyUtil.getFormField(formFields,"DateEnd") %>
    <%} else if (mode.equals("search")) {%>
<input type="hidden" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>">
<tr class="trow1">
<td width="170" nowrap> <%=txtKeywords%>:</td>
<td><input type="text" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResult%>:</td>
<td><input type="text" name="Result" value="<%=MyUtil.getFormField(formFields,"Result") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtResources%>:</td>
<td><input type="text" name="Resources" value="<%=MyUtil.getFormField(formFields,"Resources") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtPlaningTime%>:</td>
<td><input type="text" name="PlaningTime" value="<%=MyUtil.getFormField(formFields,"PlaningTime") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDuration%>:</td>
<td><input type="text" name="Duration" value="<%=MyUtil.getFormField(formFields,"Duration") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateStart%>:</td>
<td><input type="text" name="DateStart" value="<%=MyUtil.getFormField(formFields,"DateStart") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateEnd%>:</td>
<td><input type="text" name="DateEnd" value="<%=MyUtil.getFormField(formFields,"DateEnd") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" +
    "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" + "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>
