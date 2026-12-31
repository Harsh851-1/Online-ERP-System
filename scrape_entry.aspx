<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="scrape_entry.aspx.cs" Inherits="scrape_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<asp:ToolkitScriptManager ID="scrapeentry" runat="server"></asp:ToolkitScriptManager>

<div id="content">
<div class="post">

<h2 class="title"><a>Scrape Entry</a></h2>
<hr />

<asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>

<fieldset>
<legend style="font-size:x-large">Scrape Detail</legend>

<table>

<tr>
<td>Scrape No.</td>
<td>:</td>
<td>
<asp:TextBox ID="txtscrape_no" ReadOnly="true" runat="server"></asp:TextBox>
</td>

<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>

<td>Scrape Date</td>
<td>:</td>
<td>
<asp:TextBox ID="txtscrape_date" runat="server"></asp:TextBox>

<asp:CalendarExtender
ID="CalendarExtender1"
Format="dd/MMM/yyyy"
TargetControlID="txtscrape_date"
runat="server">
</asp:CalendarExtender>

</td>
</tr>


<tr>
<td>Item Name</td>
<td>:</td>
<td>

<asp:DropDownList
ID="ddlitm_name"
runat="server"
DataSourceID="SqlDataSource2"
DataTextField="item_name"
DataValueField="item_id"
onselectedindexchanged="ddlitm_name_SelectedIndexChanged">
</asp:DropDownList>

<asp:SqlDataSource
ID="SqlDataSource2"
runat="server"
ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
SelectCommand="SELECT item_id,item_name FROM item_master">
</asp:SqlDataSource>

</td>
</tr>


<tr>
<td>Scrape Quantity</td>
<td>:</td>
<td>

<asp:TextBox ID="txtscrapeqty" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="txtscrapeqty123"
Display="None"
runat="server"
ErrorMessage="Enter Scrape Quantity"
ControlToValidate="txtscrapeqty">
</asp:RequiredFieldValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender4"
runat="server"
TargetControlID="txtscrapeqty123">
</asp:ValidatorCalloutExtender>

<asp:RegularExpressionValidator
ID="txtscrapeqty1234"
ControlToValidate="txtscrapeqty"
ValidationExpression="^[0-9]+$"
runat="server"
ErrorMessage="Enter Valid Scrape Quantity"
Display="None">
</asp:RegularExpressionValidator>

<asp:ValidatorCalloutExtender
ID="ValidatorCalloutExtender5"
runat="server"
TargetControlID="txtscrapeqty1234">
</asp:ValidatorCalloutExtender>

</td>
</tr>

</table>

</fieldset>

<br />

<center>

<asp:Button
ID="btnSubmit"
runat="server"
CssClass="btn-submit" 
Text="Submit"
Height="40px"
Width="90px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button
ID="btnReset"
runat="server"
Text="Reset"
CssClass="btn-reset"
Height="40px"
Width="90px"
OnClick="btnReset_Click" />

</center>

</div>
</div>

</asp:Content>