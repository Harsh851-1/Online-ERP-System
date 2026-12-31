<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="sthome.aspx.cs" Inherits="sthome" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="page-title">
    Store Department 
</div>

<div class="store-dashboard">

    <div class="store-card">
        <img src="images/inward.png" alt="Inward" />
        <a href="inward.aspx">Inward Material</a>
    </div>

    <div class="store-card">
        <img src="images/outward.png" alt="Outward" />
        <a href="outward.aspx">Outward Material</a>
    </div>

    <div class="store-card">
        <img src="images/stock.png" alt="Stock" />
        <a href="stock.aspx">Maintain Stock</a>
    </div>

    <div class="store-card">
        <img src="images/waste.png" alt="Waste" />
        <a href="scrape_entry.aspx">Waste / Return Material</a>
    </div>

</div>

</asp:Content>

