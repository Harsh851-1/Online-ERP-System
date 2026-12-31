<%@ Page Title="" Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="PaySlip.aspx.cs" Inherits="PaySlip" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style>
        .box {
            width: 400px;
            margin: auto;
            border: 2px solid #007bff;
            padding: 20px;
            border-radius: 10px;
            background-color: #f4f8ff;
        }

        .title {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #007bff;
        }

        table {
            width: 100%;
        }

        td {
            padding: 6px;
        }

        .print-btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }

        .print-btn:hover {
            background-color: #0056b3;
        }

        /* Hide button when printing */
        @media print {
            .print-btn {
                display: none;
            }
        }
    </style>

    <script type="text/javascript">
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

    <!-- PRINT AREA -->
    <div id="printArea">
        <div class="box">

            <div class="title">Employee Pay Slip</div>
            <hr />

            <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label>

            <table>
                <tr>
                    <td><b>Employee ID</b></td>
                    <td><asp:Label ID="Label2" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Name</b></td>
                    <td><asp:Label ID="Label3" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Designation</b></td>
                    <td><asp:Label ID="Label9" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Salary Month</b></td>
                    <td><asp:Label ID="Label5" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Basic Salary</b></td>
                    <td><asp:Label ID="Label6" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Gross Salary</b></td>
                    <td><asp:Label ID="Label8" runat="server" /></td>
                </tr>
                <tr>
                    <td><b>Net Salary</b></td>
                    <td><asp:Label ID="Label7" runat="server" /></td>
                </tr>
            </table>

        </div>
    </div>

    <br />

    <!-- PRINT BUTTON -->
    <div style="text-align:center;">
        <asp:Button ID="btnPrint" runat="server" Text="🖨 Print PaySlip" 
            OnClientClick="printDiv(); return false;" CssClass="print-btn" />
    </div>

</asp:Content>