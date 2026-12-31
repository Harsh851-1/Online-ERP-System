<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="leave.aspx.cs" Inherits="leave" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="leavetool" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2>LEAVE APPLICATION</h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend>Leave</legend>

<table>

<tr>
<td>Leave ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtleave_id" runat="server" ReadOnly="true"></asp:TextBox>
</td>
</tr>

<tr>
<td>Leave Application on</td>
<td>:</td>
<td>
<asp:TextBox ID="txtleave_app" runat="server"></asp:TextBox>

<asp:CalendarExtender ID="applcalender" runat="server"
TargetControlID="txtleave_app"
Format="dd/MMM/yyyy" />
</td>
</tr>

<tr>
<td>Employee Name</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddlempname" runat="server"
DataSourceID="SqlDataSource1"
DataTextField="emp_name"
DataValueField="emp_id"
AutoPostBack="true"
OnSelectedIndexChanged="ddlempname_SelectedIndexChanged">
</asp:DropDownList>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT emp_id, emp_name FROM emp_detail">
</asp:SqlDataSource>

</td>
</tr>

<tr>
<td>Leave From</td>
<td>:</td>
<td>
<asp:TextBox ID="txtleave_from_date" runat="server"></asp:TextBox>

<asp:CalendarExtender ID="fromcalender"
runat="server"
TargetControlID="txtleave_from_date"
Format="dd/MMM/yyyy" />
</td>

<td>To:</td>
<td>
<!-- ✅ FIXED ID HERE -->
<asp:TextBox ID="txtleave_to_date" runat="server"></asp:TextBox>

<asp:CalendarExtender ID="toCalendar"
runat="server"
TargetControlID="txtleave_to_date"
Format="dd/MMM/yyyy" />
</td>
</tr>

<tr>
<td>Reason</td>
<td>:</td>
<td>
<asp:TextBox ID="txtreason" runat="server" TextMode="MultiLine"></asp:TextBox>
</td>
</tr>

<tr>
<td>Status</td>
<td>:</td>
<td>
<asp:TextBox ID="txtstatus" runat="server" Text="Pending" ReadOnly="true"></asp:TextBox>
</td>
</tr>

</table>

</fieldset>

<br /><br />

<center>

<asp:Button ID="btnSubmit" runat="server"
Text="Submit"
CssClass="btn-submit"
Height="40"
Width="90"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button ID="btnReset" runat="server"
Text="Reset"
Height="40"
CssClass="btn-reset"
Width="90"
OnClick="btnReset_Click"
CausesValidation="false" />

</center>

</div>
</div>

</asp:Content>