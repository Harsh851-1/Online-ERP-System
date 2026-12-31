<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="cust_record.aspx.cs" Inherits="cust_record" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="custrecord" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title">Customer Records</h2>
<hr />

<!-- SEARCH BOX MOVED TO TOP -->

<table width="100%">
<tr>


<asp:TextBox 
    ID="txtsearch" 
    runat="server" 
    Width="220px"
    placeholder="Search Customer">
</asp:TextBox>

&nbsp;

<asp:Button 
    ID="btnSearch"
    runat="server"
    Text="Search"
    CssClass="btn-search"
    CausesValidation="False"
    OnClick="btnSearch_Click" />


</tr>
</table>

<br />

<table>

<tr>
<td>Customer ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtcust_id" ReadOnly="true" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Name</td>
<td>:</td>
<td>
<asp:TextBox ID="txtname" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Address</td>
<td>:</td>
<td>
<asp:TextBox ID="txtaddress" TextMode="MultiLine" runat="server"></asp:TextBox>
</td>
</tr>

<tr>
<td>Contact Number</td>
<td>:</td>
<td>
<asp:TextBox ID="txtcont" MaxLength="10" runat="server"></asp:TextBox>
</td>
</tr>

</table>

<br /><br />

<asp:Button 
    ID="btnModify"
    runat="server"
    Text="Modify"
    CssClass="btn-modify"
    OnClick="btnModify_Click" />

&nbsp;&nbsp;&nbsp;

<asp:Button 
    ID="btnDelete"
    runat="server"
    Text="Delete"
    CssClass="btn-danger"
    OnClick="btnDelete_Click"
    OnClientClick="return confirm('Are you sure want to Delete?');" />

<br /><br />

<!-- GRIDVIEW -->

<asp:GridView 
    ID="cust_grid" 
    runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="cust_id"
    OnSelectedIndexChanged="cust_grid_SelectedIndexChanged">

<Columns>

<asp:CommandField ShowSelectButton="True" />

<asp:BoundField DataField="cust_id" HeaderText="Cust ID" />

<asp:BoundField DataField="cust_name" HeaderText="Cust Name" />

<asp:BoundField DataField="address" HeaderText="Address" />

<asp:BoundField DataField="contact_no" HeaderText="Contact No" />

</Columns>

</asp:GridView>

</div>
</div>

</asp:Content>
