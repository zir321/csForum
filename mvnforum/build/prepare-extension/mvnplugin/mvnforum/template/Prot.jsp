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
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="128" maxlength="256" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.Targets, "<%=txtTargets%>")) return false;
  if (isBlank(document.mvnform.Activities, "<%=txtActivities%>")) return false;
  if (isBlank(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (isBlank(document.mvnform.Function, "<%=txtFunction%>")) return false;
  if (isBlank(document.mvnform.Legend, "<%=txtLegend%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ') + "&" +
    "Legend=" + document.mvnform.Legend.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %><BR>
<%=txtLegend%>: <%=MyUtil.getFormField(formFields,"Legend") %>
    <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtPriority%>:</td>
<td><input type="text" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ') + "&" +
    "Legend=" + document.mvnform.Legend.value.replace('&',' ');
  return true;
}
</script>
    <%}

  /* User is not Moderator */
  } else {
    if (mode.equals("input")) {%>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtPriority%>:</td>
<td><input type="text" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap><span class="requiredfield">*</span> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="128" maxlength="256" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.Targets, "<%=txtTargets%>")) return false;
  if (isBlank(document.mvnform.Activities, "<%=txtActivities%>")) return false;
  if (isBlank(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (isBlank(document.mvnform.Function, "<%=txtFunction%>")) return false;
  if (isBlank(document.mvnform.Legend, "<%=txtLegend%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ') + "&" +
    "Legend=" + document.mvnform.Legend.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %><BR>
<%=txtLegend%>: <%=MyUtil.getFormField(formFields,"Legend") %>
    <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td width="170" nowrap> <%=txtPriority%>:</td>
<td><input type="text" name="Priority" value="<%=MyUtil.getFormField(formFields,"Priority") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtTargets%>:</td>
<td><input type="text" name="Targets" value="<%=MyUtil.getFormField(formFields,"Targets") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtActivities%>:</td>
<td><input type="text" name="Activities" value="<%=MyUtil.getFormField(formFields,"Activities") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateTarget%>:</td>
<td><input type="text" name="DateTarget" value="<%=MyUtil.getFormField(formFields,"DateTarget") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtFunction%>:</td>
<td><input type="text" name="Function" value="<%=MyUtil.getFormField(formFields,"Function") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" +
    "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ') + "&" +
    "Legend=" + document.mvnform.Legend.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>
