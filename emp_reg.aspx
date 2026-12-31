<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="emp_reg.aspx.cs" Inherits="emp_reg" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ToolkitScriptManager ID="empreg" runat="server">
    </asp:ToolkitScriptManager>
                <div id="content">
                   <div class="post">
                      <h2 class="title"><a>Employee Registration</a></h2>
                      <hr />
                       <asp:Label ID="error" runat="server" ForeColor="Red"></asp:Label>
                       <fieldset><legend style="font-size:x-large">User Detail</legend>
                       <table>
                       <tr>
                           <td style="width:225">
                              Employee ID
                           </td>
                           <td style="width:10">
                              :
                           </td>
                           <td style="width:306">
                               <asp:TextBox ID="txtemp_id" runat="server" ReadOnly="true" ></asp:TextBox>
                           </td>
                       </tr>
                       
                       <tr>
                       <td style="width:225">
                              Designation
                       </td>
                       <td style="width:10">
                              :
                       </td>
                       <td style="width:306">
                           <asp:DropDownList ID="ddldesig" runat="server" DataSourceID="SqlDataSource1" 
                               DataTextField="desig_name" DataValueField="desig_id">
                           </asp:DropDownList>
                           <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                               ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                               SelectCommand="SELECT [desig_name], [desig_id] FROM [desig_master]">
                           </asp:SqlDataSource>
                       </td>
                       </tr>
                       <tr>
                           <td style="width:225">
                               Username
                           </td>
                           <td style="width:10">
                               :
                           </td>
                           <td style="width:306">
                               <asp:TextBox ID="txtuser" runat="server"></asp:TextBox>
                               <asp:RequiredFieldValidator ID="user123" runat="server" Display="None" ControlToValidate="txtuser" ErrorMessage="Enter Username"></asp:RequiredFieldValidator>
                               <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender1"  TargetControlID="user123" runat="server">
                               </asp:ValidatorCalloutExtender>
                               <asp:RegularExpressionValidator ID="user1234" runat="server" Display="None" ErrorMessage="Enter Valid Username" ControlToValidate="txtuser" ValidationExpression="^[a-zA-Z0-9]+$"></asp:RegularExpressionValidator>
                               <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender2" TargetControlID="user1234" runat="server">
                               </asp:ValidatorCalloutExtender>
                           </td>
                       </tr>
                       <tr>
                           <td style="width:225">
                               Password
                           </td>
                           <td style="width:10">
                               :
                           </td>
                           <td style="width:306">
                               <asp:TextBox ID="txtpassword" runat="server" TextMode="Password"></asp:TextBox>
                               <asp:RequiredFieldValidator ID="password123" Display="None" ControlToValidate="txtpassword" runat="server" ErrorMessage="Enter Password"></asp:RequiredFieldValidator>
                               <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender3" TargetControlID="password123" runat="server">
                               </asp:ValidatorCalloutExtender>
                               <asp:PasswordStrength ID="PasswordStrength1" TargetControlID="txtpassword" runat="server">
                               </asp:PasswordStrength>
                               </td>
                       </tr>
                       <tr>
                           <td style="width:225">
                               Re-Enter Password
                           </td>
                           <td style="width:10">
                               :
                           </td>
                           <td style="width:306">
                               <asp:TextBox ID="txtrepassword" runat="server" TextMode="Password"></asp:TextBox>
                               <asp:RequiredFieldValidator ID="repassword123" Display="None" ControlToValidate="txtrepassword" runat="server" ErrorMessage="Enter Re-Password"></asp:RequiredFieldValidator>
                               <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender4" TargetControlID="repassword123" runat="server">
                                   </asp:ValidatorCalloutExtender>
                               <asp:CompareValidator ID="repassword1234" runat="server" ErrorMessage="Password Does Not Match" Display="None" ControlToCompare="txtpassword" ControlToValidate="txtrepassword"></asp:CompareValidator>
                               <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender5" TargetControlID="repassword1234" runat="server">
                               </asp:ValidatorCalloutExtender>
                           </td>
                       </tr>
                       
                       </table>
                       </fieldset>
                   </div>
                   <div class="post">
                       <div class="entry">
                       <fieldset><legend style="font-size:x-large">Personal Detail</legend>
                           <table>
                               <tr>
                                   <td style="width:225">
                                       Name
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                  <td style="width:306">
                                       <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="name123" runat="server" ControlToValidate="txtname" Display="None" ErrorMessage="Enter Name"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender6" TargetControlID="name123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                       <asp:RegularExpressionValidator ID="name1234" runat="server" ValidationExpression="^[a-zA-Z\s]+$" Display="None" ControlToValidate="txtname" ErrorMessage="Enter Valid Name"></asp:RegularExpressionValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender7" TargetControlID="name1234" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                               <tr>
                                   <td style="width:225">
                                       Gender
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                   <td style="width:306">
                                       <asp:RadioButtonList ID="gender" runat="server" RepeatDirection="Horizontal">
                                           <asp:ListItem Value="M">Male</asp:ListItem>
                                           <asp:ListItem Value="F">Female</asp:ListItem>
                                       </asp:RadioButtonList>
                                       <asp:RequiredFieldValidator ID="gender123" ControlToValidate="gender" Display="None" runat="server" ErrorMessage="Select Gender"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender8" TargetControlID="gender123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                               <tr>
                                   <td style="width:225">
                                       Date Of Birth
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                   <td style="width:306">
                                       <asp:TextBox ID="txtdob" runat="server" AutoPostBack="False"></asp:TextBox>
                                       <asp:CalendarExtender ID="CalendarExtender1" Format="dd/MMM/yyyy" TargetControlID="txtdob" runat="server"></asp:CalendarExtender>
                                       <asp:RequiredFieldValidator ID="dob123" Display="None" ControlToValidate="txtdob" runat="server" ErrorMessage="Select Date of Birth"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender18" TargetControlID="dob123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                               <tr>
                                   <td style="width:225">
                                       Address
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                   <td style="width:306">
                                       <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine"></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="address123" ControlToValidate="txtaddress" Display="None" runat="server" ErrorMessage="Enter Address"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender9" TargetControlID="address123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                               <tr>
                                   <td style="width:225">
                                       Contact Number
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                   <td style="width:306">
                                       <asp:TextBox ID="txtcont" MaxLength="10" runat="server"></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="cont123" ControlToValidate="txtcont" Display="None" runat="server" ErrorMessage="Enter Contact Number"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender10" TargetControlID="cont123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                       <asp:RegularExpressionValidator ID="cont1234" ControlToValidate="txtcont" Display="None" runat="server" ErrorMessage="Enter Valid Contact Number" ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender11" TargetControlID="cont1234" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                               <tr>
                                   <td style="width:225">
                                      E-Mail ID
                                   </td>
                                   <td style="width:10">
                                       :
                                   </td>
                                   <td style="width:306">
                                       <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
                                       <asp:RequiredFieldValidator ID="email123" ControlToValidate="txtemail" Display="None" runat="server" ErrorMessage="Enter E-Mail"></asp:RequiredFieldValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender12" TargetControlID="email123" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                       <asp:RegularExpressionValidator ID="email1234" ControlToValidate="txtemail" Display="None" runat="server" ErrorMessage="Enter Valid E-Mail ID" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                                       <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender13" TargetControlID="email1234" runat="server">
                                       </asp:ValidatorCalloutExtender>
                                   </td>
                               </tr>
                           </table>
                       </fieldset>
                       </div>
                   </div>
                   <div class="post">
                   <fieldset><legend style="font-size:x-large">Bank Detail</legend>
                       <table>
                          <tr>
                              <td style="width:225">
                                  Bank Name
                              </td>
                              <td style="width:10">
                                  :
                              </td>
                              <td style="width:306">
                                  <asp:TextBox ID="txtbname" runat="server"></asp:TextBox>
                                  <asp:RequiredFieldValidator ID="nameb123" ControlToValidate="txtbname" Display="None" runat="server" ErrorMessage="Enter Bank Name"></asp:RequiredFieldValidator>
                                  <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender14" TargetControlID="nameb123" runat="server">
                                      </asp:ValidatorCalloutExtender>
                                      <asp:RegularExpressionValidator ID="nameb1234" ControlToValidate="txtbname" Display="None" ValidationExpression="^[a-zA-Z]+$" runat="server" ErrorMessage="Enter Valid Bank Name">
                                      </asp:RegularExpressionValidator>
                                  <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender15" TargetControlID="nameb1234" runat="server">
                                  </asp:ValidatorCalloutExtender>
                              </td>
                          </tr>
                          <tr>
                              <td style="width:225">
                                  Account Number
                              </td>
                              <td style="width:10">
                                  :
                              </td>
                              <td style="width:306">
                                  <asp:TextBox ID="txtacno" runat="server"></asp:TextBox>
                                  <asp:RequiredFieldValidator ID="accno123" ControlToValidate="txtacno" Display="None" runat="server" ErrorMessage="Enter Account Number"></asp:RequiredFieldValidator>
                                  <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender16" TargetControlID="accno123" runat="server">
                                  </asp:ValidatorCalloutExtender>
                                  <asp:RegularExpressionValidator ID="accno1234" ControlToValidate="txtacno" Display="None" runat="server" ErrorMessage="Enter Valid Account Number" ValidationExpression="^[a-zA-Z0-9]+$"></asp:RegularExpressionValidator>
                                  <asp:ValidatorCalloutExtender ID="ValidatorCalloutExtender17" TargetControlID="accno1234" runat="server">
                                  </asp:ValidatorCalloutExtender>
                              </td>
                          </tr>
                     </table>
                   </fieldset>
                       <br />
                       
                       &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                       
                       <asp:Button 
ID="btnSubmit" 
runat="server" 
Text="Submit" 
CssClass="btn-submit"
Height="40px" 
Width="100px"
OnClick="btnSubmit_Click" />

&nbsp;&nbsp;&nbsp;&nbsp;

<asp:Button 
ID="btnReset" 
runat="server" 
Text="Reset" 
CssClass="btn-reset"
Height="40px" 
Width="100px"
CausesValidation="false"
OnClick="btnReset_Click" />
                   </div>
                   
                </div>
</asp:Content>

