<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="emp_pslip.aspx.cs" Inherits="emp_pslip" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<style>
.btn-generate{
    background:#007bff;
    color:white;
    border:none;
    padding:8px 18px;
    font-weight:bold;
    border-radius:4px;
    cursor:pointer;
}
.btn-generate:hover{
    background:#0056b3;
}
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
<div class="post">

<br />

<asp:Button 
    ID="btngenerate" 
    runat="server"
    Text="Generate Slip"
    CssClass="btn-generate"
    OnClick="btngenerate_Click" />

<br /><br />

<asp:GridView 
ID="empslip123" 
runat="server"
AutoGenerateColumns="False"
DataKeyNames="emp_atte_id"
OnSelectedIndexChanged="empslip123_SelectedIndexChanged">

<Columns>
<asp:CommandField ShowSelectButton="True" />
<asp:BoundField DataField="emp_atte_id" HeaderText="Attendance ID" />
<asp:BoundField DataField="emp_id" HeaderText="Emp ID"/>
<asp:BoundField DataField="month_year" HeaderText="Month-Year"/>
<asp:BoundField DataField="present_day" HeaderText="Present Day"/>
<asp:BoundField DataField="absent_day" HeaderText="Absent Day"/>
<asp:BoundField DataField="half_day" HeaderText="Half Day"/>
</Columns>

</asp:GridView>

</div>
</div>

</asp:Content>