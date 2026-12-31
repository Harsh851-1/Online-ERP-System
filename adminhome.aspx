<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="adminhome.aspx.cs" Inherits="adminhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<h2 class="page-title">Admin </h2>

<div class="dashboard">

    <div class="card">
        <img src="images/resources.png" />
        <a href="hrhome.aspx">Human Resource</a>
    </div>

    <div class="card">
        <img src="images/Wallet.png" />
        <a href="achome.aspx">Account</a>
    </div>

    <div class="card">
        <img src="images/Shopping Cart.png" />
        <a href="puhome.aspx">Purchase</a>
    </div>

    <div class="card">
        <img src="images/icons8-store-50.png" />
        <a href="sthome.aspx">Store</a>
    </div>

    <div class="card">
        <img src="images/sales.png" />
        <a href="sahome.aspx">Sales</a>
    </div>

    <div class="card">
        <img src="images/register_11746630.png" />
        <a href="reg.aspx">Registration</a>
    </div>
    
</div>

</asp:Content>