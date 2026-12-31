<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="pur_inv.aspx.cs" Inherits="pur_inv" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
<div class="post">

<br />

<asp:Button 
ID="btnGenerate" 
runat="server" 
Text="Generate Invoice" 
CssClass="btn-submit" 
Height="40px" 
Width="150px"
OnClick="btnGenerate_Click" />

<br />
<br />

<asp:Panel ID="Panel1" ScrollBars="Horizontal" runat="server">

<asp:GridView 
ID="purinv123" 
runat="server" 
AutoGenerateColumns="False"
BackColor="#DEBA84"
BorderColor="#DEBA84"
BorderStyle="None"
BorderWidth="1px"
CellPadding="3"
CellSpacing="2"
DataKeyNames="pur_id"
OnSelectedIndexChanged="salinv123_SelectedIndexChanged"
DataSourceID="SqlDataSource1">

<RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />

<Columns>

<asp:CommandField ShowSelectButton="True" />

<asp:BoundField 
DataField="pur_id"
HeaderText="Purchase ID"
SortExpression="pur_id"
ReadOnly="True" />

<asp:BoundField
DataField="pur_date"
HeaderText="Purchase Date"
SortExpression="pur_date"
DataFormatString="{0:dd-MMM-yyyy}" />

<asp:BoundField
DataField="bill_no"
HeaderText="Bill No."
SortExpression="bill_no" />

<asp:BoundField
DataField="item_name"
HeaderText="Item Name"
SortExpression="item_name" />

<asp:BoundField
DataField="vend_name"
HeaderText="Vendor Name"
SortExpression="vend_name" />

<asp:BoundField
DataField="received_qty"
HeaderText="Received Quantity"
SortExpression="received_qty" />

<asp:BoundField
DataField="billed_amount"
HeaderText="Bill Amount"
SortExpression="billed_amount" />

</Columns>

<FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
<PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
<SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
<HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />

</asp:GridView>

</asp:Panel>

<asp:SqlDataSource 
ID="SqlDataSource1" 
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT * FROM viewPurchaseInvoice">
</asp:SqlDataSource>

</div>
</div>

</asp:Content>