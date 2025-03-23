<%@ page import="com.mvnforum.MyUtil,
                 java.io.File,
                 net.myvietnam.mvncore.util.FileUtil,
                 com.mvnforum.MVNForumConfig,
                 com.mvnforum.db.MemberBean,
                 java.util.Iterator,
                 java.util.Collection,
                 com.mvnforum.db.DAOFactory"%>
<%@ include file="/mvnplugin/mvnforum/template/inc_template.jsp"%>

<%
  String formFields = "";
  formFields = (String)session.getAttribute("formFields");
  String mode = (String)session.getAttribute("mode");
  Boolean threadModerator = (Boolean)session.getAttribute("threadModerator");
  int forumID = ((Integer)session.getAttribute("forumID")).intValue();
  session.setAttribute("messageInput",new Boolean(false));

    if (mode.equals("input")) {%>
<tr class="trow1">
<td><span class="requiredfield">*</span> <%=txtForm%>:</td>
<td>
  <select name="Form" style="width: 220px;">
  <option value="" selected> </option>
  <%
  File[] files = FileUtil.getFiles(MyUtil.getForumDir(forumID));
  for (int i= 0; i< files.length; i++) {
    if (MyUtil.getFormField(formFields,"Form").equals(files[i].getName())) {%>
      <option value="<%= files[i].getName() %>" selected><%= files[i].getName() %></option>
    <% }else {%>
       <option value="<%= files[i].getName() %>" ><%= files[i].getName() %></option>
  <%}}%>
  </select>
</td>
</tr>
<tr class="trow1">
<td><span class="requiredfield">*</span> <%=txtPriority%>:</td>
<td>
  <select name="Priority" style="width: 220px;">
  <option value="" selected> </option>
  <%
  for (int i= 1; i< 6; i++) {
    if (MyUtil.getFormField(formFields,"Priority").equals("" + i)) {%>
      <option value="<%= i %>" selected><%= i %></option>
    <% }else {%>
       <option value="<%= i %>" ><%= i %></option>
  <%}}%>
  </select>
</td>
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
<tr class="trow1">
<td width="170" nowrap> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="128" maxlength="256" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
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
<td width="170" nowrap> <%=txtDateStart%>:</td>
<td><input type="text" name="DateStart" value="<%=MyUtil.getFormField(formFields,"DateStart") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtDateEnd%>:</td>
<td><input type="text" name="DateEnd" value="<%=MyUtil.getFormField(formFields,"DateEnd") %>" size="20" maxlength="20" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>

<script type="text/javascript">
function ValidateFields() {
  if (isBlank(document.mvnform.Priority, "<%=txtPriority%>")) return false;
  if (isBlank(document.mvnform.PlaningTime, "<%=txtPlaningTime%>")) return false;
  if (isBlank(document.mvnform.Duration, "<%=txtDuration%>")) return false;
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Legend=" + document.mvnform.Legend.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtForm%>: <%=MyUtil.getFormField(formFields,"Form") %><BR>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtInterface%>: <%=MyUtil.getFormField(formFields,"Interface") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtDateDone%>: <%=MyUtil.getFormField(formFields,"DateDone") %><BR>
<%=txtResource%>: <%=MyUtil.getFormField(formFields,"Resource") %><BR>
<%=txtLegend%>: <%=MyUtil.getFormField(formFields,"Legend") %><BR>
<%=txtPlaningTime%>: <%=MyUtil.getFormField(formFields,"PlaningTime") %><BR>
<%=txtDuration%>: <%=MyUtil.getFormField(formFields,"Duration") %><BR>
<%=txtDateStart%>: <%=MyUtil.getFormField(formFields,"DateStart") %><BR>
<%=txtDateEnd%>: <%=MyUtil.getFormField(formFields,"DateEnd") %>
     <%} else if (mode.equals("search")) {%>
<tr class="trow1">
<td> <%=txtForm%>:</td>
<td>
  <select name="Form" style="width: 220px;">
  <option value="" selected> </option>
  <%
  File[] files = FileUtil.getFiles(MyUtil.getForumDir(forumID));
  for (int i= 0; i< files.length; i++) {
    if (MyUtil.getFormField(formFields,"Form").equals(files[i].getName())) {%>
      <option value="<%= files[i].getName() %>" selected><%= files[i].getName() %></option>
    <% }else {%>
       <option value="<%= files[i].getName() %>" ><%= files[i].getName() %></option>
  <%}}%>
  </select>
</td>
</tr>
<tr class="trow1">
<td> <%=txtPriority%>:</td>
<td>
  <select name="Priority" style="width: 220px;">
  <option value="" selected> </option>
  <%
  for (int i= 1; i< 6; i++) {
    if (MyUtil.getFormField(formFields,"Priority").equals("" + i)) {%>
      <option value="<%= i %>" selected><%= i %></option>
    <% }else {%>
       <option value="<%= i %>" ><%= i %></option>
  <%}}%>
  </select>
</td>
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
<tr class="trow1">
<td width="170" nowrap> <%=txtResource%>:</td>
<td><input type="text" name="Resource" value="<%=MyUtil.getFormField(formFields,"Resource") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
</tr>
<tr class="trow1">
<td width="170" nowrap> <%=txtLegend%>:</td>
<td><input type="text" name="Legend" value="<%=MyUtil.getFormField(formFields,"Legend") %>" size="70" maxlength="70" class="bginput" tabindex="1" onKeyUp="initTyper(this);"></td>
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
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  if (!isValidDate(document.mvnform.DateStart, "<%=txtDateStart%>")) return false;
  if (!isValidDate(document.mvnform.DateEnd, "<%=txtDateEnd%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Legend=" + document.mvnform.Legend.value.replace('&',' ') + "&" +
    "PlaningTime=" + document.mvnform.PlaningTime.value.replace('&',' ') + "&" + "Duration=" + document.mvnform.Duration.value.replace('&',' ') + "&" +
    "DateStart=" + document.mvnform.DateStart.value.replace('&',' ') + "&" + "DateEnd=" + document.mvnform.DateEnd.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
