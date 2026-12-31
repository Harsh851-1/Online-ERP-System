<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="emp_record.aspx.cs" Inherits="emp_record" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2>Employee Records</h2>
<hr />

<!-- SEARCH AREA -->
<div class="search-area">
<tr>
<td align="right">
<label>Search :</label>

<asp:TextBox ID="txtsearch" runat="server"></asp:TextBox>

<asp:Button ID="btnsearch" runat="server"
Text="Search"
CssClass="btn-search"
OnClick="btnsearch_Click"
CausesValidation="False" />
</tr>

</div>

<br />

<table>

<tr>
<td>Employee ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtemp_id" runat="server" ReadOnly="true"></asp:TextBox>
</td>

<td>Name</td>
<td>:</td>
<td>
<asp:TextBox ID="txtname" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Designation</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddldesig" runat="server"
DataSourceID="SqlDataSource1"
DataTextField="desig_name"
DataValueField="desig_id">
</asp:DropDownList>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT desig_id, desig_name FROM desig_master">
</asp:SqlDataSource>

</td>

<td>Gender</td>
<td>:</td>
<td>

<asp:RadioButtonList ID="gender" runat="server" RepeatDirection="Horizontal">
<asp:ListItem Value="M">Male</asp:ListItem>
<asp:ListItem Value="F">Female</asp:ListItem>
</asp:RadioButtonList>

</td>
</tr>

<tr>
<td>Username</td>
<td>:</td>
<td>
<asp:TextBox ID="txtuser" runat="server"></asp:TextBox>
</td>

<td>Date Of Birth</td>
<td>:</td>
<td>

<asp:TextBox ID="txtdob" runat="server"></asp:TextBox>

<asp:CalendarExtender
ID="CalendarExtender1"
TargetControlID="txtdob"
Format="dd/MMM/yyyy"
runat="server">
</asp:CalendarExtender>

</td>
</tr>

<tr>
<td>Password</td>
<td>:</td>
<td>
<asp:TextBox ID="txtpassword" runat="server"></asp:TextBox>
</td>

<td>Address</td>
<td>:</td>
<td>
<asp:TextBox ID="txtaddress" TextMode="MultiLine" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Contact No</td>
<td>:</td>
<td>
<asp:TextBox ID="txtcont" runat="server"></asp:TextBox>
</td>

<td>Email</td>
<td>:</td>
<td>
<asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Bank Name</td>
<td>:</td>
<td>
<asp:TextBox ID="txtbname" runat="server"></asp:TextBox>
</td>

<td>Account No</td>
<td>:</td>
<td>
<asp:TextBox ID="txtacno" runat="server"></asp:TextBox>
</td>
</tr>

</table>

<!-- BUTTONS -->
<div class="form-action-area">

<div class="action-buttons">

<asp:Button ID="btnmodify" runat="server"
Text="Modify"
CssClass="btn-modify"
OnClick="btnmodify_Click" />

<asp:Button ID="btndelete" runat="server"
Text="Delete"
CssClass="btn-danger"
OnClick="btndelete_Click"
OnClientClick="return confirm('Are you sure want to Delete?')" />

</div>

</div>

<br />

<asp:GridView ID="emp_grid" runat="server"
AutoGenerateColumns="False"
DataKeyNames="emp_id"
CssClass="modern-grid"
OnSelectedIndexChanged="emp_grid_SelectedIndexChanged">

<Columns>

<asp:CommandField ShowSelectButton="True" />

<asp:BoundField DataField="emp_id" HeaderText="Emp ID" />
<asp:BoundField DataField="username" HeaderText="Username" />
<asp:BoundField DataField="emp_name" HeaderText="Name" />
<asp:BoundField DataField="gender" HeaderText="Gender" />
<asp:BoundField DataField="contact_no" HeaderText="Contact No" />
<asp:BoundField DataField="email_id" HeaderText="Email" />

</Columns>

</asp:GridView>

</div>
</div>

</asp:Content>