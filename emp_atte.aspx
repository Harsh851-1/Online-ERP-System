<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="emp_atte.aspx.cs" Inherits="emp_atte" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ScriptManager ID="empatte" runat="server"></asp:ScriptManager>

<div id="content">
<div class="post">

<h2 class="title">Employee Attendance</h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>

<table>

<tr>
<td>Attendance ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtemp_atte_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Department Name</td>
<td>:</td>
<td>
<asp:DropDownList ID="ddldept_name" runat="server"
AutoPostBack="True"
OnSelectedIndexChanged="ddldept_name_SelectedIndexChanged">
</asp:DropDownList>
</td>
</tr>

<tr>
<td>Employee Name</td>
<td>:</td>
<td>
<asp:DropDownList ID="ddlemp_name" runat="server"></asp:DropDownList>
</td>
</tr>

<tr>
<td>Month</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddlmonth" runat="server">
<asp:ListItem Value="">Select Month</asp:ListItem>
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

<asp:DropDownList ID="ddlyear" runat="server">
<asp:ListItem Value="2023">2023</asp:ListItem>
<asp:ListItem Value="2024">2024</asp:ListItem>
<asp:ListItem Value="2025">2025</asp:ListItem>
<asp:ListItem Value="2026">2026</asp:ListItem>
<asp:ListItem Value="2027">2027</asp:ListItem>
</asp:DropDownList>

</td>
</tr>

<tr>
<td>Present Days</td>
<td>:</td>
<td>
<asp:TextBox ID="txtpresent" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Absent Days</td>
<td>:</td>
<td>
<asp:TextBox ID="txtabsent" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Half Days</td>
<td>:</td>
<td>
<asp:TextBox ID="txthalf" runat="server"></asp:TextBox>
</td>
</tr>

</table>

</fieldset>

<br />

<div style="text-align:center">

<asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="btn-submit" OnClick="btnsubmit_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button ID="btnreset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnreset_Click" CausesValidation="false" />

</div>

</div>
</div>

</asp:Content>