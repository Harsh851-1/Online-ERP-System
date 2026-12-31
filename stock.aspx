<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="stock.aspx.cs" Inherits="stock" Title="Online ERP System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="content">
    <div class="post">
        <asp:GridView ID="stock123" runat="server" AutoGenerateColumns="False" 
            BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" 
            CellPadding="3" CellSpacing="2" 
            onselectedindexchanged="stock123_SelectedIndexChanged" 
            DataSourceID="SqlDataSource1">
            <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
            <Columns>
                <asp:BoundField DataField="item_name" 
                    HeaderText="Item Name" SortExpression="item_name" />
                <asp:BoundField DataField="Purchase" HeaderText="Purchase" 
                    SortExpression="Purchase" />
                <asp:BoundField DataField="Sales" HeaderText="Sales" 
                    SortExpression="Sales" />
                <asp:BoundField DataField="Scrape" HeaderText="Scrape" 
                    SortExpression="Scrape" />
                <asp:BoundField DataField="SiH" 
                    HeaderText="SiH" SortExpression="SiH" 
                    ReadOnly="True" />
            </Columns>
            <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
            <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            SelectCommand="SELECT [item_name], [Purchase], [Sales], [Scrape], [SiH] FROM [viewfinalstock]">
        </asp:SqlDataSource>
    </div>
</div>
</asp:Content>

