<%@ Page Title="" Language="VB" MasterPageFile="~/User/User.master" AutoEventWireup="false" CodeFile="Enquiry.aspx.vb" Inherits="User_Enquiry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style11 {
        font-size: x-large;
        text-align: center;
        color: #FFFFFF;
        background-color: #003399;
    }
    .auto-style13 {
        color: #FFFFFF;
        background-color: #003399;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
    <tr>
        <td class="auto-style11" colspan="2"><strong>Enquiry</strong></td>
    </tr>
    <tr>
        <td class="auto-style3">Name :</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtname" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Email :</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtemail" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Subject :</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtsubject" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Message :</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtmessage" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3" colspan="2">
            <asp:Button ID="btnsubmit" runat="server" CssClass="auto-style13" Height="30px" Text="Submit" Width="100px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btncancel" runat="server" CssClass="auto-style13" Height="30px" Text="Cancel" Width="100px" />
        </td>
    </tr>
</table>
</asp:Content>

