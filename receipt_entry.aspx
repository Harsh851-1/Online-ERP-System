<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="receipt_entry.aspx.cs" Inherits="reciept_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">



</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="recieptentry" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title">Customer Payment</h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Payment Detail</legend>

<table>

<tr>
<td>Receipt ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtrec_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td style="width:60px"></td>

<td>Receipt Date</td>
<td>:</td>
<td>
<asp:TextBox ID="txtrec_date" runat="server"></asp:TextBox>

<asp:CalendarExtender ID="CalendarExtender1"
runat="server"
TargetControlID="txtrec_date"
Format="dd/MMM/yyyy">
</asp:CalendarExtender>

</td>
</tr>


<tr>
<td>Customer Name</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddlcustomer" runat="server"
DataSourceID="SqlDataSource1"
DataTextField="cust_name"
DataValueField="cust_id">
</asp:DropDownList>

<asp:SqlDataSource ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT cust_id,cust_name FROM cust_detail">
</asp:SqlDataSource>

</td>
</tr>


<tr>
<td>Bill No.</td>
<td>:</td>
<td>
<asp:TextBox ID="txtbill_no" runat="server"></asp:TextBox>
</td>
</tr>


<tr>
<td>Receipt Amount</td>
<td>:</td>
<td>
<asp:TextBox ID="rec_amount" runat="server"></asp:TextBox>
</td>
</tr>


<tr>
<td>Receipt Mode</td>
<td>:</td>
<td>

<asp:DropDownList ID="ddlrec_mode" runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlrec_mode_SelectedIndexChanged">

<asp:ListItem>Cheque</asp:ListItem>
<asp:ListItem>Demand Draft</asp:ListItem>
<asp:ListItem>Cash</asp:ListItem>

</asp:DropDownList>

</td>
</tr>


<tr>

<td><asp:Label ID="Label6" runat="server" Text="Bank Name"></asp:Label></td>
<td>:</td>
<td>
<asp:TextBox ID="txtbank_name" runat="server"></asp:TextBox>
</td>

<td></td>

<td><asp:Label ID="Label8" runat="server" Text="Cheque No."></asp:Label></td>
<td>:</td>

<td>
<asp:TextBox ID="txtno" runat="server"></asp:TextBox>
</td>

</tr>

</table>

</fieldset>


<br />

<div class="form-buttons">

<asp:Button
ID="btnSubmit"
runat="server"
Text="Submit"
CssClass="btn-submit"
OnClick="ibsubmit_Click" />

<asp:Button
ID="btnReset"
runat="server"
Text="Reset"
CssClass="btn-reset"
OnClick="ibreset_Click" />

</div>

</div>
</div>

</asp:Content>