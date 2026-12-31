<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="achome.aspx.cs" Inherits="achomemp" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="page-title">
    Account Department 
</div>

<div class="account-dashboard">

    <div class="account-card">
        <img src="images/cust_pay.png" alt="Customer Payment" />
        <a href="receipt_entry.aspx">Customer Payment</a>
    </div>

    <div class="account-card">
        <img src="images/Vend_pay.png" alt="Vendor Payment" />
        <a href="payment_entry.aspx">Vendor Payment</a>
    </div>

    <div class="account-card">
        <img src="images/emp_sly.png" alt="Employee Salary" />
        <a href="salary_entry.aspx">Employee Salary</a>
    </div>

    <div class="account-card logout-card">
        <img src="images/logout.png" alt="Logout" />
        <a href="login.aspx" onclick="return confirm('Are you sure want to logout?')">Logout</a>
    </div>

</div>

</asp:Content>