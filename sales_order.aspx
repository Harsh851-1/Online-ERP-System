<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="sales_order.aspx.cs" Inherits="sales_order" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="salesorder" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Sales Order</a></h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Order Detail</legend>

<table>

<tr>
<td>SO ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtso_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td>&nbsp;&nbsp;&nbsp;</td>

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
<td>Customer Name</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlcust_name"
runat="server"
DataSourceID="SqlDataSource1"
DataTextField="cust_name"
DataValueField="cust_id">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT cust_id,cust_name FROM cust_detail">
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
<td>SO Quantity</td>
<td>:</td>
<td>
<asp:TextBox ID="txtso_qty" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Price</td>
<td>:</td>
<td>
<asp:TextBox ID="txtprice" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Gross Amount</td>
<td>:</td>
<td>
<asp:TextBox ID="txtgross_amt" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Tax Amount</td>
<td>:</td>
<td>
<asp:TextBox ID="txttax_amt" runat="server"></asp:TextBox>
<asp:Label ID="lblreq" runat="server" ForeColor="Red"></asp:Label>
</td>
</tr>

<tr>
<td>Net Amount</td>
<td>:</td>
<td>
<asp:TextBox ID="txtnet_amt" runat="server"></asp:TextBox>
</td>
</tr>

</table>

</fieldset>

<br />

<center>

<asp:Button
ID="btnCalculate"
runat="server"
Text="Calculate"
CssClass="btn-approve" 
Height="40px"
Width="100px"
OnClick="btnCalculate_Click"
CausesValidation="false" />

&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnSubmit"
runat="server"
CssClass="btn-submit" 
Text="Submit"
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