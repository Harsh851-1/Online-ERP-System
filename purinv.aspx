<%@ Page Title="" Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="purinv.aspx.cs" Inherits="purinv" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<style>
    .box {
        width: 450px;
        margin: auto;
        border: 2px solid #007bff;
        padding: 20px;
        border-radius: 10px;
        background-color: #f4f8ff;
    }

    .title {
        text-align: center;
        font-size: 24px;
        font-weight: bold;
        color: #007bff;
    }

    table { width: 100%; }
    td { padding: 6px; }

    .print-btn {
        background-color: #007bff;
        color: white;
        padding: 10px 20px;
        border: none;
        cursor: pointer;
        border-radius: 5px;
    }

    @media print {
        .print-btn { display: none; }
    }
</style>

<script>
    function printDiv() {
        var content = document.getElementById("printArea").innerHTML;
        var original = document.body.innerHTML;

        document.body.innerHTML = content;
        window.print();
        document.body.innerHTML = original;
    }
</script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="printArea">
<div class="box">

    <div class="title">Purchase Invoice</div>
    <hr />

    <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label>

    <table>
        <tr><td><b>Purchase ID</b></td><td><asp:Label ID="Label2" runat="server" /></td></tr>
        <tr><td><b>Date</b></td><td><asp:Label ID="Label3" runat="server" /></td></tr>
        <tr><td><b>Bill No</b></td><td><asp:Label ID="Label9" runat="server" /></td></tr>
        <tr><td><b>Item Name</b></td><td><asp:Label ID="Label5" runat="server" /></td></tr>
        <tr><td><b>Vendor Name</b></td><td><asp:Label ID="Label6" runat="server" /></td></tr>
        <tr><td><b>Quantity</b></td><td><asp:Label ID="Label8" runat="server" /></td></tr>
        <tr><td><b>Units</b></td><td><asp:Label ID="Label11" runat="server" /></td></tr>
        <tr><td><b>Address</b></td><td><asp:Label ID="Label10" runat="server" /></td></tr>
        <tr><td><b>Total Amount</b></td><td><asp:Label ID="Label7" runat="server" /></td></tr>
    </table>

</div>
</div>

<br />

<center>
<asp:Button ID="btnPrint" runat="server"
    Text="🖨 Print Invoice"
    OnClientClick="printDiv(); return false;"
    CssClass="print-btn" />
</center>

</asp:Content>