<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="comment.aspx.cs" Inherits="comment" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="comment123" runat="server"></asp:ToolkitScriptManager>

<div id="content">
    <div class="post">

        <h2 class="title">COMMENTS</h2>
        <hr />

        <!-- MESSAGE -->
        <asp:Label ID="lblmsg" runat="server"></asp:Label>

        <!-- COMMENT BOX -->
        <div class="comment-box">

            <asp:TextBox ID="txtcomment" runat="server"
                TextMode="MultiLine"
                CssClass="comment-text"></asp:TextBox>

            <!-- VALIDATOR -->
            <asp:RequiredFieldValidator 
                ID="txtcomment123" 
                runat="server" 
                ErrorMessage="Enter Comments"
                ControlToValidate="txtcomment"
                Display="None">
            </asp:RequiredFieldValidator>

            <asp:ValidatorCalloutExtender 
                ID="ValidatorCalloutExtender1" 
                runat="server"
                TargetControlID="txtcomment123">
            </asp:ValidatorCalloutExtender>

            <!-- BUTTONS -->
            <div class="btn-area">

                <asp:Button 
                    ID="btnSubmit"
                    runat="server"
                    Text="Submit"
                    CssClass="erp-btn" 
                    OnClick="btnSubmit_Click" />

                <asp:Button 
                    ID="btnReset"
                    runat="server"
                    Text="Reset"
                    CssClass="erp-btn-reset"
                    CausesValidation="false"
                    OnClick="btnReset_Click" />

            </div>

        </div>

    </div>
</div>

</asp:Content>