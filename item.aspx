<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="item.aspx.cs" Inherits="item" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<%--<style>

.search-box{
    display:flex;
    align-items:center;
    gap:15px;
    margin-bottom:25px;
}

.search-input{
    width:300px;
    height:36px;
    padding-left:10px;
    border:1px solid #ccc;
    border-radius:6px;
}

.search-button{
    background:#2f4aa0;
    color:white;
    border:none;
    padding:9px 20px;
    border-radius:6px;
    font-weight:600;
    cursor:pointer;
}

.search-button:hover{
    background:#1e347c;
}

</style>--%>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="item1234" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Item Registration</a></h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>
<br />

<!-- SEARCH BAR AT TOP -->
<div class="search-box">

<asp:TextBox 
ID="txtsearch" 
runat="server"
CssClass="search-input"
placeholder="Search Item Name">
</asp:TextBox>

<asp:Button 
ID="btnSearch"
runat="server"
Text="Search"
CssClass="btn-search"
OnClick="btnSearch_Click"
CausesValidation="False" />

</div> <br />

<table>

<tr>
<td>Item ID</td>
<td>:</td>
<td>
<asp:TextBox ID="txtitemid" runat="server" ReadOnly="True"></asp:TextBox>
</td>
</tr>

<tr>
<td>Item Name</td>
<td>:</td>
<td>

<asp:TextBox ID="txtname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="txtname123" Display="None" runat="server"
ErrorMessage="Enter Name" ControlToValidate="txtname"></asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1"
runat="server" TargetControlID="txtname123"></asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator ID="txtbill_no1234"
ValidationExpression="^[A-Za-z\s-]+$"
ControlToValidate="txtname"
runat="server"
ErrorMessage="Enter Valid Name"
Display="None"></asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2"
TargetControlID="txtbill_no1234"
runat="server"></asp:ValidatorCalloutExtender>

</td>
</tr>

<tr>
<td>Item Unit</td>
<td>:</td>
<td>

<asp:TextBox ID="txtunit" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="txtunit123"
Display="None"
runat="server"
ErrorMessage="Enter Unit"
ControlToValidate="txtunit"></asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender3"
runat="server"
TargetControlID="txtunit123"></asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator ID="txtunit1234"
ValidationExpression="^[a-zA-Z0-9\-./]+$"
ControlToValidate="txtunit"
runat="server"
ErrorMessage="Enter Valid Unit"
Display="None"></asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender4"
runat="server"
TargetControlID="txtunit1234"></asp:ValidatorCalloutExtender>

</td>
</tr>

</table>

<br />

<asp:Button ID="btnSubmit" runat="server"
Text="Submit"
CssClass="btn-submit"
Width="90px"
Height="40px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button ID="btnModify" runat="server"
Text="Modify"
CssClass="btn-reset"
Width="90px"
Height="40px"
OnClick="btnModify_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button ID="btnDelete" runat="server"
Text="Delete"
CssClass="btn-reset"
Width="90px"
Height="40px"
OnClick="btnDelete_Click"
OnClientClick="return confirm('Are you sure want to Delete?')" />

<br /><br />

<asp:GridView ID="item123"
runat="server"
AutoGenerateColumns="False"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
DataKeyNames="item_id"
OnSelectedIndexChanged="item123_SelectedIndexChanged">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>

<asp:CommandField ShowSelectButton="True" />

<asp:BoundField DataField="item_id" HeaderText="item_id" ReadOnly="True" />

<asp:BoundField DataField="item_name" HeaderText="item_name" />

<asp:BoundField DataField="item_units" HeaderText="item_units" />

</Columns>

<FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
<PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
<SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
<HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />

</asp:GridView>

<asp:SqlDataSource ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT * FROM [item_master]">
</asp:SqlDataSource>

</div>
</div>

</asp:Content>