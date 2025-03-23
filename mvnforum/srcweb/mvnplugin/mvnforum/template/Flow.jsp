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

  /* User is Moderator */
  if (threadModerator.booleanValue()) {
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
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');;
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtForm%>: <%=MyUtil.getFormField(formFields,"Form") %><BR>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtReferences%>: <%=MyUtil.getFormField(formFields,"References") %><BR>
<%=txtPredecessor%>: <%=MyUtil.getFormField(formFields,"Predecessor") %><BR>
<%=txtSuccessor%>: <a href="viewmember?member=<%=MyUtil.getFormField(formFields,"Successor") %>" class="memberName"><%=MyUtil.getFormField(formFields,"Successor") %></a><BR>
<%=txtProcessType%>: <%=MyUtil.getFormField(formFields,"ProcessType") %><BR>
<%=txtObject%>: <%=MyUtil.getFormField(formFields,"Object") %><BR>
<%=txtResource%>: <%=MyUtil.getFormField(formFields,"Resource") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %>
    <%} else if (mode.equals("search")) {%>
<input type="hidden" name="Form" value="<%=MyUtil.getFormField(formFields,"Form") %>">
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
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');;
  return true;
}
</script>
    <%}

  /* User is not Moderator */
  } else {
    if (mode.equals("input")) {%>
<input type="hidden" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>">
<input type="hidden" name="References" value="<%=MyUtil.getFormField(formFields,"References") %>">
<input type="hidden" name="Predecessor" value="<%=MyUtil.getFormField(formFields,"Predecessor") %>">
<input type="hidden" name="Successor" value="<%=MyUtil.getFormField(formFields,"Successor") %>">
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
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');;
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtForm%>: <%=MyUtil.getFormField(formFields,"Form") %><BR>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtProcessType%>: <%=MyUtil.getFormField(formFields,"ProcessType") %><BR>
<%=txtObject%>: <%=MyUtil.getFormField(formFields,"Object") %><BR>
<%=txtResource%>: <%=MyUtil.getFormField(formFields,"Resource") %><BR>
<%=txtFunction%>: <%=MyUtil.getFormField(formFields,"Function") %>
    <%} else if (mode.equals("search")) {%>
<input type="hidden" name="Form" value="<%=MyUtil.getFormField(formFields,"Form") %>">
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
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "References=" + document.mvnform.References.value.replace('&',' ') + "&" +
    "Predecessor=" + document.mvnform.Predecessor.value.replace('&',' ') + "&" + "Successor=" + document.mvnform.Successor.value.replace('&',' ') + "&" +
    "ProcessType=" + document.mvnform.ProcessType.value.replace('&',' ') + "&" + "Object=" + document.mvnform.Object.value.replace('&',' ') + "&" +
    "Resource=" + document.mvnform.Resource.value.replace('&',' ') + "&" + "Function=" + document.mvnform.Function.value.replace('&',' ');;
  return true;
}
</script>
    <%}%>
  <%}%>
