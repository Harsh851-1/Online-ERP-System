<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Test.aspx.cs" Inherits="Test" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        SelectCommand="SELECT * FROM [cust_detail]"></asp:SqlDataSource>
    <asp:DataList ID="DataList1" runat="server" DataKeyField="cust_id" 
        DataSourceID="SqlDataSource1">
        <ItemTemplate>
            cust_id:
            <asp:Label ID="cust_idLabel" runat="server" Text='<%# Eval("cust_id") %>' />
            <br />
            cust_name:
            <asp:Label ID="cust_nameLabel" runat="server" Text='<%# Eval("cust_name") %>' />
            <br />
            address:
            <asp:Label ID="addressLabel" runat="server" Text='<%# Eval("address") %>' />
            <br />
            contact_no:
            <asp:Label ID="contact_noLabel" runat="server" 
                Text='<%# Eval("contact_no") %>' />
            <br />
<br />
        </ItemTemplate>
    </asp:DataList>
    </form>
</body>
</html>
