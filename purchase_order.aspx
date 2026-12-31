<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="purchase_order.aspx.cs" Inherits="purchase_order" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="purchaseorder" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title">Purchase Order</h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Order Detail</legend>

<table>

<tr>
<td>PO ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtpo_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td></td>

<td>PO Date</td>
<td>:</td>
<td>

<asp:TextBox ID="txtpo_date" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtpo_date123"
ControlToValidate="txtpo_date"
runat="server"
ErrorMessage="Enter Date"
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender1"
TargetControlID="txtpo_date123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:CalendarExtender
ID="applcalender"
Format="dd/MMM/yyyy"
TargetControlID="txtpo_date"
runat="server">
</asp:CalendarExtender>

</td>
</tr>

<tr>
<td>Vendor Name</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlvend_name"
runat="server"
DataSourceID="SqlDataSource1"
DataTextField="vend_name"
DataValueField="vend_id">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT vend_id,vend_name FROM vend_detail">
</asp:SqlDataSource>

</td>

<td></td>

<td>Request Date</td>
<td>:</td>
<td>

<asp:TextBox ID="txtreq_date" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtreq_date123"
ControlToValidate="txtreq_date"
runat="server"
ErrorMessage="Enter Date"
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender2"
TargetControlID="txtreq_date123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:CalendarExtender
ID="CalendarExtender2"
Format="dd/MMM/yyyy"
TargetControlID="txtreq_date"
runat="server">
</asp:CalendarExtender>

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
SelectCommand="SELECT item_name,item_id FROM item_master">
</asp:SqlDataSource>

</td>
</tr>

<tr>
<td>Request Quantity</td>
<td>:</td>
<td>

<asp:TextBox ID="txtreq_qty" runat="server"></asp:TextBox>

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

</td>

<td>
<asp:Label ID="lblreq" ForeColor="Red" runat="server"></asp:Label>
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
Width="100px"
Height="40px"
CausesValidation="false"
OnClick="btnCalculate_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnSubmit"
runat="server"
Text="Submit"
CssClass="btn-submit" 
Width="100px"
Height="40px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnReset"
runat="server"
Text="Reset"
CssClass="btn-reset"
Width="100px"
Height="40px"
CausesValidation="false"
OnClick="btnReset_Click" />

</center>

</div>
</div>

</asp:Content>