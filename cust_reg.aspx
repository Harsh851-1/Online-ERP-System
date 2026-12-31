<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="cust_reg.aspx.cs" Inherits="cust_reg" Title="Online ERP System" %> 

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">



</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="custreg" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>CUSTOMER REGISTRATION</a></h2>
<hr />

<asp:Label ID="error" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Customer Detail</legend>

<table>

<tr>
<td style="width:225">Customer ID</td>
<td style="width:10">:</td>
<td style="width:306">
<asp:TextBox ID="txtcust_id" runat="server" ReadOnly="true"></asp:TextBox>
</td>
</tr>

<tr>
<td>Customer Name</td>
<td>:</td>
<td>
<asp:TextBox ID="txtcustname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="custname123"
ControlToValidate="txtcustname"
Display="None"
runat="server"
ErrorMessage="Enter Name">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1"
TargetControlID="custname123"
runat="server"/>

<asp:RegularExpressionValidator
ID="custname1234"
ControlToValidate="txtcustname"
Display="None"
runat="server"
ValidationExpression="^[a-zA-Z]+$"
ErrorMessage="Enter Valid Name">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2"
TargetControlID="custname1234"
runat="server"/>

</td>
</tr>

<tr>
<td>Address</td>
<td>:</td>
<td>

<asp:TextBox ID="txtcustadd" TextMode="MultiLine" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="custadd123"
ControlToValidate="txtcustadd"
Display="None"
runat="server"
ErrorMessage="Enter Address">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender3"
TargetControlID="custadd123"
runat="server"/>

</td>
</tr>

<tr>
<td>Contact Number</td>
<td>:</td>
<td>

<asp:TextBox ID="txtcustcontact" MaxLength="10" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="custcontact123"
ControlToValidate="txtcustcontact"
Display="None"
runat="server"
ErrorMessage="Enter Contact Number">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender4"
TargetControlID="custcontact123"
runat="server"/>

<asp:RegularExpressionValidator
ID="custcontact1234"
ControlToValidate="txtcustcontact"
Display="None"
runat="server"
ValidationExpression="^[0-9]{10}$"
ErrorMessage="Enter Valid Number">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender5"
TargetControlID="custcontact1234"
runat="server"/>

</td>
</tr>

</table>

</fieldset>

<br />

<div style="text-align:center">

<asp:Button
ID="btnsubmit"
runat="server"
Text="Submit"
CssClass="btn-submit"
OnClick="btnsubmit_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnreset"
runat="server"
Text="Reset"
CssClass="btn-reset"
CausesValidation="false"
OnClick="btnreset_Click" />

</div>

</div>
</div>

</asp:Content>