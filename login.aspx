<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="_Default" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>ERP System - Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="login.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">

    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server" />

    <div class="overlay"></div>

    <div class="login-container">

        <h2>ERP SYSTEM</h2>
        <p class="subtitle">Enterprise Resource Planning</p>
        <hr />

        <asp:Label ID="error" runat="server" CssClass="error-label"></asp:Label>

        <!-- USERNAME -->
        <div class="input-group">
            <asp:TextBox ID="txtuser"
                runat="server"
                CssClass="input-box"
                placeholder="Enter Username">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvUser"
                runat="server"
                ControlToValidate="txtuser"
                ErrorMessage="Enter User Name"
                CssClass="validator"
                Display="Dynamic" />
        </div>

        <!-- PASSWORD -->
        <div class="input-group">
            <asp:TextBox ID="txtpass"
                runat="server"
                TextMode="Password"
                CssClass="input-box"
                placeholder="Enter Password">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvPass"
                runat="server"
                ControlToValidate="txtpass"
                ErrorMessage="Enter Password"
                CssClass="validator"
                Display="Dynamic" />
        </div>
       <%-- <a href="ForgotPassword.aspx" class="forgot-link">Forgot Password?</a>--%>

        <div class="button-group">
            <asp:Button ID="btnSubmit"
runat="server"
Text="Log In"
CssClass="login-btn"
OnClick="btnSubmit_Click" />

           <%-- <asp:Button ID="btnReset"
                runat="server"
                Text="RESET"
                CssClass="btn-reset"
                OnClick="btnReset_Click" />--%>
        </div>

                <a href="ForgotPassword.aspx" class="forgot-link">Forgot Password?</a>

    </div>

</form>
</body>
</html>