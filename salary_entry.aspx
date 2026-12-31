<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="salary_entry.aspx.cs" Inherits="salary_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="salaryentry" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Employee Salary</a></h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Salary Detail</legend>

<table>

<tr>
<td>Salary ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtsal_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Salary Date</td>
<td>:</td>
<td>
<asp:TextBox ID="txtsal_date" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="txtsal_date123"
Display="None"
runat="server"
ErrorMessage="Enter Date"
ControlToValidate="txtsal_date" />

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1"
runat="server"
TargetControlID="txtsal_date123" />

<asp:CalendarExtender ID="CalendarExtender1"
Format="dd/MMM/yyyy"
TargetControlID="txtsal_date"
runat="server" />

</td>
</tr>

<tr>
<td>Select Department</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddldept"
runat="server"
DataSourceID="SqlDataSource1"
DataTextField="dept_name"
DataValueField="dept_id"
AutoPostBack="True"
OnSelectedIndexChanged="ddldept_SelectedIndexChanged" />

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT * FROM dept_master" />

</td>
</tr>

<tr>
<td>Employee Name</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlemp"
runat="server"
OnSelectedIndexChanged="ddlemp_SelectedIndexChanged" />

</td>
</tr>

<tr>
<td>Month</td>
<td>:</td>
<td>

<asp:DropDownList ID="month" runat="server">
<asp:ListItem Value="Jan">January</asp:ListItem>
<asp:ListItem Value="Feb">February</asp:ListItem>
<asp:ListItem Value="Mar">March</asp:ListItem>
<asp:ListItem Value="Apr">April</asp:ListItem>
<asp:ListItem Value="May">May</asp:ListItem>
<asp:ListItem Value="Jun">June</asp:ListItem>
<asp:ListItem Value="Jul">July</asp:ListItem>
<asp:ListItem Value="Aug">August</asp:ListItem>
<asp:ListItem Value="Sep">September</asp:ListItem>
<asp:ListItem Value="Oct">October</asp:ListItem>
<asp:ListItem Value="Nov">November</asp:ListItem>
<asp:ListItem Value="Dec">December</asp:ListItem>
</asp:DropDownList>

&nbsp;&nbsp;

<asp:DropDownList ID="year" runat="server">
<asp:ListItem>2024</asp:ListItem>
<asp:ListItem>2025</asp:ListItem>
<asp:ListItem>2026</asp:ListItem>
</asp:DropDownList>

</td>
</tr>

<tr>
<td>Salary Amount</td>
<td>:</td>
<td>

<asp:TextBox ID="sal_amount" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtsal_amount123"
Display="None"
runat="server"
ErrorMessage="Enter Salary Amount"
ControlToValidate="sal_amount" />

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2"
runat="server"
TargetControlID="txtsal_amount123" />

</td>
</tr>

<tr>
<td>Salary Mode</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddlpay_mode"
runat="server"
OnSelectedIndexChanged="ddlpay_mode_SelectedIndexChanged">

<asp:ListItem Value="Cheque">Cheque</asp:ListItem>

</asp:DropDownList>

</td>
</tr>

<tr>
<td>Bank Name</td>
<td>:</td>
<td>

<asp:TextBox ID="txtbank_name" runat="server"></asp:TextBox>

</td>

<td>&nbsp;&nbsp;&nbsp;</td>

<td>Cheque No.</td>
<td>:</td>

<td>

<asp:TextBox ID="txtno" runat="server"></asp:TextBox>

</td>

</tr>

</table>

</fieldset>

<br />
<center>

<asp:Button
ID="btnsubmit"
runat="server"
Text="Submit"
CssClass="btn-submit"
OnClick="btnsubmit_Click" />

&nbsp;&nbsp;

<asp:Button
ID="btnreset"
runat="server"
Text="Reset"
CssClass="btn-reset"
OnClick="btnreset_Click" />

</center>

</div>
</div>

</asp:Content>