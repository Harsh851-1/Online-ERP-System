<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="change_password.aspx.cs" Inherits="change_password" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <asp:ToolkitScriptManager ID="changepassword" runat="server"></asp:ToolkitScriptManager>

    <div id="content">
        <div class="post">

            <h2 class="title">Change Password</h2>
            <hr />

            <asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

            <table>
                <tr>
                    <td>Current Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txtcurpass" TextMode="Password" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="txtcurpass123" ControlToValidate="txtcurpass"
                            runat="server" ErrorMessage="Enter Current Password" Display="None">
                        </asp:RequiredFieldValidator>
                        <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1"
                            TargetControlID="txtcurpass123" runat="server">
                        </asp:ValidatorCalloutExtender>
                    </td>
                </tr>
                <tr>
                    <td>New Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txtnewpass" TextMode="Password" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="txtnewpass123" ControlToValidate="txtnewpass"
                            runat="server" ErrorMessage="Enter New Password" Display="None">
                        </asp:RequiredFieldValidator>
                        <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2"
                            TargetControlID="txtnewpass123" runat="server">
                        </asp:ValidatorCalloutExtender>
                        <asp:PasswordStrength ID="PasswordStrength1"
                            TargetControlID="txtnewpass" runat="server">
                        </asp:PasswordStrength>
                    </td>
                </tr>
                <tr>
                    <td>Re-Type Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txtrepass" TextMode="Password" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="txtrepass123" ControlToValidate="txtrepass"
                            runat="server" ErrorMessage="Re-Write Password" Display="None">
                        </asp:RequiredFieldValidator>
                        <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender3"
                            TargetControlID="txtrepass123" runat="server">
                        </asp:ValidatorCalloutExtender>
                        <asp:CompareValidator ID="match" ControlToCompare="txtnewpass"
                            ControlToValidate="txtrepass" Display="None" runat="server"
                            ErrorMessage="Password Does Not Match">
                        </asp:CompareValidator>
                        <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender4"
                            TargetControlID="match" runat="server">
                        </asp:ValidatorCalloutExtender>
                    </td>
                </tr>
            </table>

            <div class="form-buttons">
                <asp:Button ID="btnSubmit" runat="server"
                    Text="Submit"
                    CssClass="btn-submit"
                    OnClick="btnSubmit_Click" />

                <asp:Button ID="btnReset" runat="server"
                    Text="Reset"
                    CssClass="btn-reset"
                    CausesValidation="false"
                    OnClick="btnReset_Click" />
            </div>

        </div>
    </div>

</asp:Content>
