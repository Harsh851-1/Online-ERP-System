<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="vend_reg.aspx.cs" Inherits="vend_reg" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="vendreg" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>VENDOR REGISTRATION</a></h2>
<hr />

<asp:Label ID="error" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Vendor Detail</legend>

<table>

<tr>
<td style="width:225">
<asp:Label ID="lblvendid" runat="server" Text="Vendor ID"></asp:Label>
</td>
<td style="width:10">:</td>
<td style="width:306">
<asp:TextBox ID="txtvend_id" runat="server" ReadOnly="true"></asp:TextBox>
</td>
</tr>

<tr>
<td>
<asp:Label ID="lblvendname" runat="server" Text="Vendor Name"></asp:Label>
</td>
<td>:</td>
<td>
<asp:TextBox ID="txtvendname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator 
ID="vendname123" 
ControlToValidate="txtvendname" 
Display="None" 
runat="server" 
ErrorMessage="Enter Name" />

<asp:ValidatorCalloutExtender 
ID="ValidatorCalloutExtender1" 
TargetControlID="vendname123" 
runat="server" />

<asp:RegularExpressionValidator 
ID="vendname1234" 
ControlToValidate="txtvendname" 
Display="None" 
runat="server" 
ValidationExpression="^[a-zA-Z]+$" 
ErrorMessage="Enter Valid Name" />

<asp:ValidatorCalloutExtender 
ID="ValidatorCalloutExtender2" 
TargetControlID="vendname1234" 
runat="server" />

</td>
</tr>

<tr>
<td>
<asp:Label ID="lblvendaddress" runat="server" Text="Address"></asp:Label>
</td>
<td>:</td>
<td>
<asp:TextBox ID="txtvendadd" TextMode="MultiLine" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator 
ID="vendadd123" 
ControlToValidate="txtvendadd" 
Display="None" 
runat="server" 
ErrorMessage="Enter Address" />

<asp:ValidatorCalloutExtender 
ID="ValidatorCalloutExtender3" 
TargetControlID="vendadd123" 
runat="server" />

</td>
</tr>

<tr>
<td>
<asp:Label ID="lblvendcontact" runat="server" Text="Contact Number"></asp:Label>
</td>
<td>:</td>
<td>

<asp:TextBox ID="txtvendcontact" MaxLength="10" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator 
ID="vendcontact123" 
ControlToValidate="txtvendcontact" 
Display="None" 
runat="server" 
ErrorMessage="Enter Contact Number" />

<asp:ValidatorCalloutExtender 
ID="ValidatorCalloutExtender4" 
TargetControlID="vendcontact123" 
runat="server" />

<asp:RegularExpressionValidator 
ID="vendcontact1234" 
ControlToValidate="txtvendcontact" 
Display="None" 
runat="server" 
ValidationExpression="^[0-9]{10}$" 
ErrorMessage="Enter Valid Contact Number" />

<asp:ValidatorCalloutExtender 
ID="ValidatorCalloutExtender5" 
TargetControlID="vendcontact1234" 
runat="server" />

</td>
</tr>

</table>

</fieldset>

<br /><br />

<center>

<asp:Button 
ID="btnSubmit" 
runat="server" 
Text="Submit" 
CssClass="btn-submit"
Height="40px" 
Width="100px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button 
ID="btnReset" 
runat="server" 
Text="Reset" 
CssClass="btn-reset"
Height="40px" 
Width="100px"
CausesValidation="false"
OnClick="btnReset_Click" />

</center>

</div>
</div>

</asp:Content>