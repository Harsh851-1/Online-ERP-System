<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="reg.aspx.cs" Inherits="reg" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="page-title">
    Registration Management
</div>

<div class="reg-dashboard">

    <div class="reg-card">
        <img src="images/employee.png" alt="Employee" />
        <a href="emp_reg.aspx">Employee Registration</a>
    </div>

    <div class="reg-card">
        <img src="images/vendor.png" alt="Vendor" />
        <a href="vend_reg.aspx">Vendor Registration</a>
    </div>

    <div class="reg-card">
        <img src="images/customer.png" alt="Customer" />
        <a href="cust_reg.aspx">Customer Registration</a>
    </div>

    <div class="reg-card">
        <img src="images/item.png" alt="Item" />
        <a href="item.aspx">Item Registration</a>
    </div>

</div>

</asp:Content>

