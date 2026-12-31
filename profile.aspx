<%@ Page Language="C#" MasterPageFile="~/AfterLogin.master" AutoEventWireup="true" CodeFile="profile.aspx.cs" Inherits="profile" Title="Online ERP System" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  
                  <div id="content">
                   <div class="post">
                      <h2 class="title"><a>Employee Profile</a></h2>
                      <hr />
                       <asp:Label ID="lblmsg" runat="server" ForeColor="Red"></asp:Label>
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
                               Username
                           </td>
                           <td style="width:10">
                               :
                           </td>
                           <td style="width:306">
                               <asp:TextBox ID="txtuser" runat="server" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtname" runat="server" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtgender" runat="server" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtdob" runat="server" AutoPostBack="False" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtcont" MaxLength="10" runat="server" ReadOnly="True"></asp:TextBox>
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
                                       <asp:TextBox ID="txtemail" runat="server" ReadOnly="True"></asp:TextBox>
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
                                  <asp:TextBox ID="txtbname" runat="server" ReadOnly="True"></asp:TextBox>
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
                                  <asp:TextBox ID="txtacno" runat="server" ReadOnly="True"></asp:TextBox>
                              </td>
                          </tr>
                     </table>
                   </fieldset>
                 </div>  
                </div>

</asp:Content>

