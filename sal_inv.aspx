<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="sal_inv.aspx.cs" Inherits="sal_inv" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
<div class="post">

<br />

<asp:Button 
ID="btnGenerate"
runat="server"
Text="Generate"
CssClass="btn-submit" 
Height="40px"
Width="100px"
OnClick="btnGenerate_Click" />

<br />
<br />

<asp:Panel ID="Panel1" runat="server" ScrollBars="Horizontal">

<asp:GridView 
ID="salinv123"
runat="server"
AutoGenerateColumns="False"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
DataKeyNames="sales_bill_no"
DataSourceID="SqlDataSource1"
OnSelectedIndexChanged="salinv123_SelectedIndexChanged">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>

<asp:CommandField ShowSelectButton="True" />

<asp:BoundField 
DataField="sales_bill_no"
HeaderText="Sales Bill No."
ReadOnly="True"
SortExpression="sales_bill_no" />

<asp:BoundField
DataField="sales_date"
HeaderText="Sales Date"
DataFormatString="{0:dd-MMM-yyyy}"
SortExpression="sales_date" />

<asp:BoundField
DataField="so_no"
HeaderText="Sales Order No."
SortExpression="so_no" />

<asp:BoundField
DataField="item_id"
HeaderText="Item ID"
SortExpression="item_id" />

<asp:BoundField
DataField="sales_qty"
HeaderText="Sales Quantity"
SortExpression="sales_qty" />

<asp:BoundField
DataField="item_name"
HeaderText="Item Name"
SortExpression="item_name" />

<asp:BoundField
DataField="item_units"
HeaderText="Item Units"
SortExpression="item_units" />

<asp:BoundField
DataField="cust_id"
HeaderText="Customer ID"
SortExpression="cust_id" />

<asp:BoundField
DataField="cust_name"
HeaderText="Customer Name"
SortExpression="cust_name" />

<asp:BoundField
DataField="address"
HeaderText="Address"
SortExpression="address" />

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
SelectCommand="SELECT * FROM viewSaleInvoice">
</asp:SqlDataSource>

</asp:Panel>

</div>
</div>

</asp:Content>