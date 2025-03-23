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
<tr class="trow1">
<td><span class="requiredfield">*</span> <%=txtSuccessorW%>:</td>
<td>
  <select name="Successor" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
        MemberBean memberBean = (MemberBean)iterator.next();
        if (MyUtil.getFormField(formFields,"Successor").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
  </select>
</td>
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
  if (isBlank(document.mvnform.Successor, "<%=txtSuccessorW%>")) return false;
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Successor=" + document.mvnform.Successor.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtForm%>: <%=MyUtil.getFormField(formFields,"Form") %><BR>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtKeywords%>: <%=MyUtil.getFormField(formFields,"Keywords") %><BR>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtInterface%>: <%=MyUtil.getFormField(formFields,"Interface") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtDateDone%>: <%=MyUtil.getFormField(formFields,"DateDone") %><BR>
<%=txtSuccessorW%>: <a href="viewmember?member=<%=MyUtil.getFormField(formFields,"Successor") %>" class="memberName"><%=MyUtil.getFormField(formFields,"Successor") %></a>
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
<tr class="trow1">
<td> <%=txtSuccessorW%>:</td>
<td>
  <select name="Successor" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
        MemberBean memberBean = (MemberBean)iterator.next();
        if (MyUtil.getFormField(formFields,"Successor").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
  </select>
</td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Successor=" + document.mvnform.Successor.value.replace('&',' ');
  return true;
}
</script>
    <%}

  /* User is not Moderator */
  } else {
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
<input type="hidden" name="Keywords" value="<%=MyUtil.getFormField(formFields,"Keywords") %>">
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
<tr class="trow1">
<td><span class="requiredfield">*</span> <%=txtSuccessorW%>:</td>
<td>
  <select name="Successor" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
        MemberBean memberBean = (MemberBean)iterator.next();
        if (MyUtil.getFormField(formFields,"Successor").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
  </select>
</td>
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
  if (isBlank(document.mvnform.Successor, "<%=txtSuccessorW%>")) return false;
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Successor=" + document.mvnform.Successor.value.replace('&',' ');
  return true;
}
</script>
    <%} else if (mode.equals("output")) {%>
<hr size="1" noshade>
<%=txtForm%>: <%=MyUtil.getFormField(formFields,"Form") %><BR>
<%=txtPriority%>: <%=MyUtil.getFormField(formFields,"Priority") %><BR>
<%=txtTargets%>: <%=MyUtil.getFormField(formFields,"Targets") %><BR>
<%=txtResult%>: <%=MyUtil.getFormField(formFields,"Result") %><BR>
<%=txtInterface%>: <%=MyUtil.getFormField(formFields,"Interface") %><BR>
<%=txtActivities%>: <%=MyUtil.getFormField(formFields,"Activities") %><BR>
<%=txtResources%>: <%=MyUtil.getFormField(formFields,"Resources") %><BR>
<%=txtDateWV%>: <%=MyUtil.getFormField(formFields,"DateWV") %><BR>
<%=txtDateTarget%>: <%=MyUtil.getFormField(formFields,"DateTarget") %><BR>
<%=txtDateDone%>: <%=MyUtil.getFormField(formFields,"DateDone") %><BR>
<%=txtSuccessorW%>: <a href="viewmember?member=<%=MyUtil.getFormField(formFields,"Successor") %>" class="memberName"><%=MyUtil.getFormField(formFields,"Successor") %></a>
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
<tr class="trow1">
<td> <%=txtSuccessorW%>:</td>
<td>
  <select name="Successor" style="width: 220px;">
  <option value="" selected> </option>
  <%
    Collection memberBeans = MyUtil.getForumMembers(forumID);
    for (Iterator iterator = memberBeans.iterator(); iterator.hasNext(); ) {
        MemberBean memberBean = (MemberBean)iterator.next();
        if (MyUtil.getFormField(formFields,"Successor").equals(memberBean.getMemberName())) {%>
      <option value="<%= memberBean.getMemberName() %>" selected><%= memberBean.getMemberName() %></option>
    <% }else {%>
       <option value="<%= memberBean.getMemberName() %>" ><%= memberBean.getMemberName() %></option>
  <%}}%>
  </select>
</td>
</tr>
<script type="text/javascript">
function ValidateFields() {
  if (!isValidDate(document.mvnform.DateWV, "<%=txtDateWV%>")) return false;
  if (!isValidDate(document.mvnform.DateTarget, "<%=txtDateTarget%>")) return false;
  if (!isValidDate(document.mvnform.DateDone, "<%=txtDateDone%>")) return false;
  document.mvnform.FormFields.value = "Priority=" + document.mvnform.Priority.value.replace('&',' ') + "&" + "Form=" + document.mvnform.Form.value.replace('&',' ') + "&" +
    "Keywords=" + document.mvnform.Keywords.value.replace('&',' ') + "&" + "Targets=" + document.mvnform.Targets.value.replace('&',' ') + "&" + "Result=" + document.mvnform.Result.value.replace('&',' ') + "&" +
    "Interface=" + document.mvnform.Interface.value.replace('&',' ') + "&" + "Activities=" + document.mvnform.Activities.value.replace('&',' ') + "&" +
    "Resources=" + document.mvnform.Resources.value.replace('&',' ') + "&" + "DateWV=" + document.mvnform.DateWV.value.replace('&',' ') + "&" +
    "DateTarget=" + document.mvnform.DateTarget.value.replace('&',' ') + "&" + "DateDone=" + document.mvnform.DateDone.value.replace('&',' ') + "&" +
    "Successor=" + document.mvnform.Successor.value.replace('&',' ');
  return true;
}
</script>
    <%}%>
  <%}%>
