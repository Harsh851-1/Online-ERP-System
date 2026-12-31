<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Online ERP System</title>
    <link href="admin.css" rel="stylesheet" />
</head>

<body>
<form id="form1" runat="server">

<div id="content">
<div class="post" align="center">

<h2>RESET PASSWORD</h2>
<hr />

<asp:Label ID="error" runat="server" ForeColor="Red"></asp:Label>
<br /><br />

<table>
<tr>
    <td>Username</td>
    <td>:</td>
    <td>
        <asp:TextBox ID="txtuser" runat="server"></asp:TextBox>
    </td>
</tr>

<tr>
    <td>Email</td>
    <td>:</td>
    <td>
        <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
    </td>
</tr>

<tr>
    <td>New Password</td>
    <td>:</td>
    <td>
        <asp:TextBox ID="txtpass" runat="server" TextMode="Password"></asp:TextBox>
    </td>
</tr>
</table>

<br />

<div class="btn-area">

<asp:Button ID="btnSubmit"
runat="server"
Text="Update Password"
CssClass="erp-btn"
OnClick="btnSubmit_Click" />

<asp:Button ID="btnReset"
runat="server"
Text="Clear"
CssClass="erp-btn-reset"
OnClick="btnReset_Click" />

<asp:Button ID="btnBack"
runat="server"
Text="Back"
CssClass="btn-secondary"
OnClick="btnBack_Click" />

</div>

<br />

<asp:Label ID="lblResult" runat="server" ForeColor="Green"></asp:Label>

</div>
</div>

</form>
</body>
</html>