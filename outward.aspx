<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="outward.aspx.cs" Inherits="outward" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<%--<style>

.search-box{
    display:flex;
    align-items:center;
    gap:20px;
    margin-bottom:20px;
}

.search-input{
    width:320px;
    height:38px;
    padding-left:10px;
    border:1px solid #ccc;
    border-radius:6px;
}

.search-button{
    background:#2f4aa0;
    color:white;
    border:none;
    padding:10px 22px;
    border-radius:6px;
    font-weight:600;
    cursor:pointer;
}

.search-button:hover{
    background:#1f357a;
}

</style>--%>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
<div class="post">

<br />

<!-- SEARCH BAR -->
<div class="search-box">

<asp:TextBox 
ID="txtsearch" 
runat="server"
CssClass="search-input"
placeholder="Search Bill No / Item Name">
</asp:TextBox>

<asp:Button
ID="btnSearch"
runat="server"
Text="Search"
 CssClass="btn-search"
OnClick="btnSearch_Click"
CausesValidation="False" />

</div><br />

<asp:Panel ID="Panel1" runat="server" ScrollBars="Horizontal">

<asp:GridView
ID="outward123"
runat="server"
AutoGenerateColumns="False"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
DataKeyNames="sales_bill_no"
OnSelectedIndexChanged="outward123_SelectedIndexChanged">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>

<asp:BoundField DataField="sales_bill_no" HeaderText="Bill No." ReadOnly="True" SortExpression="sales_bill_no" />

<asp:BoundField DataField="sales_date" HeaderText="Sales Date" SortExpression="sales_date" DataFormatString="{0:dd-MMM-yyyy}" />

<asp:BoundField DataField="so_no" HeaderText="Order No." SortExpression="so_no" />

<asp:BoundField DataField="item_id" HeaderText="Item ID" SortExpression="item_id" />

<asp:BoundField DataField="item_name" HeaderText="Item Name" SortExpression="item_name" />

<asp:BoundField DataField="sales_qty" HeaderText="Quantity" SortExpression="sales_qty" />

<asp:BoundField DataField="sales_amount" HeaderText="Amount" SortExpression="sales_amount" />

</Columns>

<FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
<PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
<SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
<HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />

</asp:GridView>

<asp:SqlDataSource
ID="SqlDataSource1"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT * FROM viewSalesEntry">
</asp:SqlDataSource>

</asp:Panel>

</div>
</div>

</asp:Content>