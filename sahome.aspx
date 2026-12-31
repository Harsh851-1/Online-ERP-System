<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="sahome.aspx.cs" Inherits="sahome" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="page-title">
    Sales Department 
</div>

<div class="sales-dashboard">

    <div class="sales-card">
        <img src="images/sales_entry.png" alt="Sales Entry" />
        <a href="sales_entry.aspx">Sales Entry</a>
    </div>

    <div class="sales-card">
        <img src="images/sal_order.png" alt="Sales Order" />
        <a href="sales_order.aspx">Sales Order</a>
    </div>

    <div class="sales-card">
        <img src="images/sal_invoice.png" alt="Sales Invoice" />
        <a href="sal_inv.aspx">Sales Invoice</a>
    </div>

    <div class="sales-card">
        <img src="images/comments.png" alt="Comments" />
        <a href="comment.aspx">Comments</a>
    </div>

</div>

</asp:Content>

