<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="emp_leave.aspx.cs" Inherits="emp_leave" Title="Online ERP System" %> 

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
<div id="content">
<div class="post">
<br />

<!-- BUTTONS -->
<asp:Button ID="btnapprove" runat="server" Text="Approve" CssClass="btn-submit"
    Height="40" Width="100" OnClick="btnapprove_Click" />

<asp:Button ID="btnreject" runat="server" Text="Reject" CssClass="btn-reset"
    Height="40" Width="100" OnClick="btnreject_Click" />

<br /><br />

<!-- GRID -->
<asp:GridView ID="emp_leave123" runat="server" AutoGenerateColumns="False" 
    AllowPaging="True" PageSize="5"
    OnPageIndexChanging="emp_leave123_PageIndexChanging"
    OnSelectedIndexChanged="emp_leave123_SelectedIndexChanged"
    DataKeyNames="leave_app_id"
    CellPadding="3"
    BackColor="#DEBA84"
    BorderColor="#DEBA84"
    BorderStyle="None"
    BorderWidth="1px">

    <Columns>
        <asp:CommandField ShowSelectButton="True" />

        <asp:BoundField DataField="leave_app_id" HeaderText="App ID" ReadOnly="true" />
        <asp:BoundField DataField="leave_app_date" HeaderText="APP Date" DataFormatString="{0:dd-MMM-yyyy}" />
        <asp:BoundField DataField="emp_id" HeaderText="Emp ID" />
        <asp:BoundField DataField="emp_name" HeaderText="Emp Name" />
        <asp:BoundField DataField="leave_from_date" HeaderText="Leave From" DataFormatString="{0:dd-MMM-yyyy}" />
        <asp:BoundField DataField="leave_to_date" HeaderText="Leave To" DataFormatString="{0:dd-MMM-yyyy}" />
        <asp:BoundField DataField="reason" HeaderText="Reason" />
    </Columns>

</asp:GridView>

</div>
</div>

</asp:Content>