<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="payment_entry.aspx.cs" Inherits="payment_entry" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ToolkitScriptManager ID="paymententry" runat="server">
    </asp:ToolkitScriptManager>
              <div id="content">
                <div class="post">
                  <h2 class="title"><a>Vendor Payment</a></h2>
                  <hr />
                    <asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>
                    <fieldset>
                    <legend style="font-size:x-large">Payment Detail</legend>
                        <table>
                          <tr>
                            <td>
                              Payment ID
                            </td>
                            <td>
                              :&nbsp;&nbsp;
                            </td>
                            <td>
                                <asp:TextBox ID="txtpay_id" ReadOnly="true" runat="server"></asp:TextBox>
                            </td>
                            <td>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            </td>
                            <td>
                              Payment Date
                            </td>
                            <td>
                              :&nbsp;&nbsp;
                            </td>
                            <td>
                                <asp:TextBox ID="txtpay_date" runat="server"></asp:TextBox>
                                <asp:CalendarExtender ID="applcalender" Format="dd/MMM/yyyy" 
                                    TargetControlID="txtpay_date" runat="server"></asp:CalendarExtender>
                                <asp:RequiredFieldValidator ID="txtpay_date123" ControlToValidate="txtpay_date" Display="None" runat="server" 
                                ErrorMessage="Select Payment Date"></asp:RequiredFieldValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" TargetControlID="txtpay_date123" runat="server">
                                </asp:ValidatorCalloutExtender>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              Vendor Name
                            </td>
                            <td>
                              :
                            </td>
                            <td>
                                <asp:DropDownList ID="ddlvendor" runat="server" DataSourceID="SqlDataSource1" 
                                    DataTextField="vend_name" DataValueField="vend_id">
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                                    SelectCommand="SELECT [vend_id], [vend_name] FROM [vend_detail]">
                                </asp:SqlDataSource>
                            </td>
                          </tr>
                          <tr>
                            <td>
                                Bill No.
                            </td>
                            <td>
                              :
                            </td>
                            <td>
                                <asp:TextBox ID="txtbill_no" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="txtbill_no123" ControlToValidate="txtbill_no" Display="None" runat="server" 
                                ErrorMessage="Enter Bill Number"></asp:RequiredFieldValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2" TargetControlID="txtbill_no123" runat="server">
                                </asp:ValidatorCalloutExtender>
                                <asp:RegularExpressionValidator ID="txtbill_no1234" ControlToValidate="txtbill_no" ValidationExpression="^[0-9]+$" Display="None" runat="server" 
                                ErrorMessage="Enter Valid Bill Number"></asp:RegularExpressionValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender3" TargetControlID="txtbill_no1234" runat="server">
                                </asp:ValidatorCalloutExtender>
                            </td>
                          </tr>
                          <tr>
                            <td>
                                Payment Amount
                            </td>
                            <td>
                              :
                            </td>
                            <td>
                                <asp:TextBox ID="pay_amount" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="pay_amount123" ControlToValidate="pay_amount" Display="None" runat="server" 
                                ErrorMessage="Enter Payment Amount"></asp:RequiredFieldValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender4" TargetControlID="pay_amount123" runat="server">
                                </asp:ValidatorCalloutExtender>
                                <asp:RegularExpressionValidator ID="pay_amount1234" ControlToValidate="pay_amount" ValidationExpression="^[0-9]+$" Display="None" runat="server" 
                                ErrorMessage="Enter Valid Payment Amount"></asp:RegularExpressionValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender5" TargetControlID="pay_amount1234" runat="server">
                                </asp:ValidatorCalloutExtender>
                            </td>
                         </tr>
                         <tr>
                            <td>
                              Payment Mode
                            </td>
                            <td>
                              :
                            </td>
                            <td>
                                <asp:DropDownList ID="ddlpay_mode" runat="server" 
                                    onselectedindexchanged="ddlpay_mode_SelectedIndexChanged" 
                                    AutoPostBack="True">
                                  <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
                                  <asp:ListItem Value="Demand Draft">Demand Draft</asp:ListItem>
                                  <asp:ListItem Value="Cash">Cash</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                          </tr>
                          <tr>
                            <td>
                                <asp:Label ID="Label6" runat="server" Text="Bank Name"></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="Label9" runat="server" Text=":"></asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtbank_name" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="txtbank_name123" ControlToValidate="txtbank_name" Display="None" runat="server" 
                                ErrorMessage="Enter Bank Name"></asp:RequiredFieldValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender6" TargetControlID="txtbank_name123" runat="server">
                                </asp:ValidatorCalloutExtender>
                                <asp:RegularExpressionValidator ID="txtbank_name1234" ControlToValidate="txtbank_name" ValidationExpression="^[a-zA-Z]+$" Display="None" runat="server" 
                                ErrorMessage="Enter Valid Bank Name"></asp:RegularExpressionValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender7" TargetControlID="txtbank_name1234" runat="server">
                                </asp:ValidatorCalloutExtender>
                            </td>
                            <td>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            </td>
                            <td>
                              <asp:Label ID="Label8" runat="server" Text="Cheque No."></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="Label10" runat="server" Text=":"></asp:Label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtno" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="txtno123" ControlToValidate="txtno" Display="None" runat="server" 
                                ErrorMessage="Enter Cheque Number"></asp:RequiredFieldValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender8" TargetControlID="txtno123" runat="server">
                                </asp:ValidatorCalloutExtender>
                                <asp:RegularExpressionValidator ID="txtno1234" ControlToValidate="txtno" ValidationExpression="^[0-9]+$" Display="None" runat="server" 
                                ErrorMessage="Enter Valid Cheque Number"></asp:RegularExpressionValidator>
                                <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender9" TargetControlID="txtno1234" runat="server">
                                </asp:ValidatorCalloutExtender>
                            </td>
                          </tr>
                        </table>
                    </fieldset>
                    <br />
                   <br /><br />

<div class="btn-area">

<asp:Button 
ID="btnSubmit"
runat="server"
Text="Submit"
CssClass="erp-btn"
OnClick="ibsubmit_Click" />

<asp:Button 
ID="btnReset"
runat="server"
Text="Reset"
CssClass="erp-btn-reset"
CausesValidation="false"
OnClick="ibreset_Click" />

</div>
                </div>
              </div>     
</asp:Content>

