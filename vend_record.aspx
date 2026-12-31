<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="vend_record.aspx.cs" Inherits="vend_record" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="vendrecord" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Vendor Records</a></h2>
<hr />

<!-- SEARCH BOX MOVED TO TOP -->

<table width="100%">
<tr>


<asp:TextBox ID="txtsearch" runat="server" Width="200px"></asp:TextBox>

<asp:Button
ID="btnSearch"
runat="server"
Text="Search"
CssClass="btn-search"
Height="35px"
Width="90px"
OnClick="btnSearch_Click"
CausesValidation="False" />

</td>
</table>

<br />

<table>

<tr>
<td>Vendor ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtvend_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td><asp:Label ID="name" runat="server" Text="Name"></asp:Label></td>
<td>:</td>
<td>

<asp:TextBox ID="txtname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="name123"
runat="server"
ControlToValidate="txtname"
Display="None"
ErrorMessage="Enter Name">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender6"
TargetControlID="name123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="name1234"
runat="server"
ValidationExpression="^[a-zA-Z\s]+$"
Display="None"
ControlToValidate="txtname"
ErrorMessage="Enter Valid Name">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender7"
TargetControlID="name1234"
runat="server">
</asp:ValidatorCalloutExtender>

</td>
</tr>

<tr>
<td><asp:Label ID="lbladdress" runat="server" Text="Address"></asp:Label></td>
<td>:</td>
<td>

<asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine"></asp:TextBox>

<asp:RequiredFieldValidator
ID="address123"
ControlToValidate="txtaddress"
Display="None"
runat="server"
ErrorMessage="Enter Address">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender9"
TargetControlID="address123"
runat="server">
</asp:ValidatorCalloutExtender>

</td>
</tr>

<tr>
<td><asp:Label ID="lblcont" runat="server" Text="Contact Number"></asp:Label></td>
<td>:</td>
<td>

<asp:TextBox ID="txtcont" MaxLength="10" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="cont123"
ControlToValidate="txtcont"
Display="None"
runat="server"
ErrorMessage="Enter Contact Number">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender10"
TargetControlID="cont123"
runat="server">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="cont1234"
ControlToValidate="txtcont"
Display="None"
runat="server"
ErrorMessage="Enter Valid Contact Number"
ValidationExpression="^[0-9]{10}$">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender11"
TargetControlID="cont1234"
runat="server">
</asp:ValidatorCalloutExtender>

</td>
</tr>

</table>

<br /><br />

<asp:Button
ID="btnModify"
runat="server"
Text="Modify"
CssClass="btn-modify"
Height="40px"
Width="90px"
OnClick="btnModify_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnDelete"
runat="server"
Text="Delete"
CssClass="btn-danger"
Height="40px"
Width="90px"
OnClick="btnDelete_Click"
OnClientClick="return confirm('Are you sure want to Delete?')" />

<br /><br />

<!-- GRIDVIEW -->

<asp:GridView
ID="vend_grid"
runat="server"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
OnSelectedIndexChanged="vend_grid_SelectedIndexChanged">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>
<asp:CommandField ShowSelectButton="True" />
</Columns>

<FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
<PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
<SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
<HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />

</asp:GridView>

</div>
</div>

</asp:Content>
