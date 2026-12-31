<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="sales_entry.aspx.cs" Inherits="sales_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="salesentry" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Sales Entry</a></h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Sales Detail</legend>

<table>

<tr>
<td>Bill No.</td>
<td>:</td>
<td>
<asp:TextBox ID="txtbill_no" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td>&nbsp;&nbsp;&nbsp;&nbsp;</td>

<td>SO Date</td>
<td>:</td>
<td>

<asp:TextBox ID="txtso_date" runat="server"></asp:TextBox>

<asp:CalendarExtender
ID="CalendarExtender1"
Format="dd/MMM/yyyy"
TargetControlID="txtso_date"
runat="server">
</asp:CalendarExtender>

</td>
</tr>

<tr>
<td>Order No.</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlord_no"
runat="server"
DataSourceID="SqlDataSource1"
DataTextField="so_no"
DataValueField="so_no"
AutoPostBack="True"
OnSelectedIndexChanged="ddlord_no_SelectedIndexChanged">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT so_no FROM sales_order">
</asp:SqlDataSource>

</td>
</tr>

<tr>
<td>Item Name</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlitm_name"
runat="server"
DataSourceID="SqlDataSource2"
DataTextField="item_name"
DataValueField="item_id">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource2"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT item_id,item_name FROM item_master">
</asp:SqlDataSource>

</td>
</tr>

<tr>
<td>Quantity</td>
<td>:</td>
<td>
<asp:TextBox ID="txtqty" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Amount</td>
<td>:</td>
<td>
<asp:TextBox ID="txtamount" runat="server"></asp:TextBox>
</td>
</tr>

</table>
</fieldset>

<br />

<center>

<asp:Button
ID="btnSubmit"
runat="server"
Text="Submit"
CssClass="btn-submit" 
Height="40px"
Width="90px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnReset"
runat="server"
Text="Reset"
CssClass="btn-reset"
Height="40px"
Width="90px"
OnClick="btnReset_Click" />

</center>

</div>
</div>

</asp:Content>