<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="reocrds.aspx.cs" Inherits="reocrds" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <h2 class="page-title">Records</h2>

    <div class="dept-dashboard">

        <div class="dept-card">
            <img src="images/employee.png" alt="Employee Records" />
            <a href="emp_record.aspx">Employee Records</a>
        </div>

        <div class="dept-card">
            <img src="images/vendor.png" alt="Vendor Records" />
            <a href="vend_record.aspx">Vendor Records</a>
        </div>

        <div class="dept-card">
            <img src="images/customer.png" alt="Customer Records" />
            <a href="cust_record.aspx">Customer Records</a>
        </div>

        <div class="dept-card logout-card">
            <img src="images/logout.png" alt="Logout" />
            <a href="login.aspx" onclick="return confirm('Are you sure want to logout?')">Logout</a>
        </div>

    </div>

</asp:Content>
