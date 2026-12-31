<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="inward.aspx.cs" Inherits="inward" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
<div class="post">

<br />

<!-- SEARCH AREA -->
<div class="search-area">

<asp:TextBox 
ID="txtsearch" 
runat="server"
placeholder="Search Purchase..." />

<asp:Button
ID="btnSearch"
runat="server"
Text="Search"
CssClass="btn-search"
OnClick="btnSearch_Click"
CausesValidation="False"/>

</div>

<br />

<asp:GridView
ID="inward123"
runat="server"
AutoGenerateColumns="False"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
DataKeyNames="pur_id"
OnSelectedIndexChanged="inward123_SelectedIndexChanged">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>

<asp:BoundField DataField="pur_id" HeaderText="Purchase ID" ReadOnly="True" SortExpression="pur_id" />

<asp:BoundField DataField="pur_date" HeaderText="Purchase Date" SortExpression="pur_date" DataFormatString="{0:dd-MMM-yyyy}" />

<asp:BoundField DataField="po_id" HeaderText="Order ID" SortExpression="po_id" />

<asp:BoundField DataField="bill_no" HeaderText="Bill No" SortExpression="bill_no" />

<asp:BoundField DataField="item_name" HeaderText="Item Name" SortExpression="item_name" />

<asp:BoundField DataField="received_qty" HeaderText="Received Quantity" SortExpression="received_qty" />

<asp:BoundField DataField="billed_amount" HeaderText="Billed Amount" SortExpression="billed_amount" />

</Columns>

<FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
<PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
<SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
<HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />

</asp:GridView>

</div>
</div>

</asp:Content>