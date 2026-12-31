<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="purchase_entry.aspx.cs" Inherits="purchase_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title">Purchase Entry</h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Purchase Detail</legend>

<table>

<tr>
<td>Purchase ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtpur_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td style="width:40px"></td>

<td>Purchase Date</td>
<td>:</td>
<td>

<asp:TextBox ID="txtpur_date" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator  
ID="txtpur_date123"  
ControlToValidate="txtpur_date"
runat="server"
ErrorMessage="Enter Date"
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender1"
TargetControlID="txtpur_date123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:CalendarExtender
ID="CalendarExtender1"
Format="dd/MMM/yyyy"
TargetControlID="txtpur_date"
runat="server">
</asp:CalendarExtender>

</td>
</tr>


<tr>
<td>PO ID</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlpo_id"
runat="server"
AutoPostBack="True"
DataSourceID="SqlDataSource1"
DataTextField="po_id"
DataValueField="po_id"
OnSelectedIndexChanged="ddlpo_id_SelectedIndexChanged">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT po_id FROM purchase_order">
</asp:SqlDataSource>

</td>
</tr>


<tr>
<td>Bill No.</td>
<td>:</td>
<td>

<asp:TextBox ID="txtbill_no" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtbill_no123"
ControlToValidate="txtbill_no"
runat="server"
ErrorMessage="Enter Bill No."
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender2"
TargetControlID="txtbill_no123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="txtbill_no1234"
ControlToValidate="txtbill_no"
ValidationExpression="^[0-9]+$"
runat="server"
ErrorMessage="Enter Valid Bill No."
Display="None">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender3"
TargetControlID="txtbill_no1234"
runat="server">
</asp:ValidatorCalloutExtender>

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
<td>Received Quantity</td>
<td>:</td>
<td>

<asp:TextBox ID="txtrec_qty" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtrec_qty123"
ControlToValidate="txtrec_qty"
runat="server"
ErrorMessage="Enter Receive Quantity"
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender4"
TargetControlID="txtrec_qty123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="txtrec_qty1234"
ControlToValidate="txtrec_qty"
ValidationExpression="^[0-9]+$"
runat="server"
ErrorMessage="Enter Valid Receive Quantity"
Display="None">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender5"
TargetControlID="txtrec_qty1234"
runat="server">
</asp:ValidatorCalloutExtender>

</td>
</tr>


<tr>
<td>Bill Amount</td>
<td>:</td>
<td>

<asp:TextBox ID="txtbill_amt" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtbill_amt123"
ControlToValidate="txtbill_amt"
runat="server"
ErrorMessage="Enter Bill Amount"
Display="None">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender6"
TargetControlID="txtbill_amt123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="txtbill_amt1234"
ControlToValidate="txtbill_amt"
ValidationExpression="^[0-9]+$"
runat="server"
ErrorMessage="Enter Valid Bill Amount"
Display="None">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender7"
TargetControlID="txtbill_amt1234"
runat="server">
</asp:ValidatorCalloutExtender>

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