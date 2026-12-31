<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="puhome.aspx.cs" Inherits="purhome" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="page-title">
    Purchase Department 
</div>

<!-- ===== PURCHASE CARDS ===== -->
<div class="purchase-dashboard">

    <div class="purchase-card">
        <img src="images/pur_entry.png" alt="" />
        <a href="purchase_entry.aspx">Purchase Entry</a>
    </div>

    <div class="purchase-card">
        <img src="images/pur_order.png" alt="" />
        <a href="purchase_order.aspx">Purchase Order</a>
    </div>

    <div class="purchase-card">
        <img src="images/pur_invoice.png" alt="" />
        <a href="pur_inv.aspx">Purchase Invoice</a>
    </div>

    <div class="purchase-card">
        <img src="images/comments.png" alt="" />
        <a href="comment.aspx">Comments</a>
    </div>

</div>

<br />

<!-- ===== LOW STOCK NOTICE ===== -->
<div class="stock-alert">
    <asp:Label ID="lblnote" runat="server"
        Text="⚠ NOTICE: Below items are low in stock (Less than 10). Please refill immediately.">
    </asp:Label>
</div>

<br />

<!-- ===== MODERN GRIDVIEW ===== -->
<div class="grid-container">
    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        DataSourceID="SqlDataSource1"
        CssClass="modern-grid"
        EnableModelValidation="True">

        <Columns>
            <asp:BoundField DataField="item_name" HeaderText="Item Name" />
            <asp:BoundField DataField="SiH" HeaderText="Stock in Hand" />
        </Columns>

    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        SelectCommand="SELECT [item_name], [SiH] FROM [viewfinalstock] WHERE (SiH &lt; 10)">
    </asp:SqlDataSource>
</div>

</asp:Content>

