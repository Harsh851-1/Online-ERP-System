<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master"
    AutoEventWireup="true"
    CodeFile="hrhome.aspx.cs"
    Inherits="hrhome"
    Title="HR Dashboard - MCA ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="page-title">
    Human Resource 
</div>

<div class="hr-dashboard">

    <div class="hr-card">
        <img src="images/attendance.png" alt="Attendance" />
        <a href="emp_atte.aspx">Employee Attendance</a>
    </div>

    <div class="hr-card">
        <img src="images/leave.png" alt="Leave" />
        <a href="emp_leave.aspx">Employee Leave</a>
    </div>

    <div class="hr-card">
        <img src="images/record.png" alt="Record" />
        <a href="emp_record.aspx">Employee Record</a>
    </div>

    <div class="hr-card">
        <img src="images/payslip.png" alt="Payslip" />
        <a href="emp_pslip.aspx">Employee Payslip</a>
    </div>

</div>

</asp:Content>