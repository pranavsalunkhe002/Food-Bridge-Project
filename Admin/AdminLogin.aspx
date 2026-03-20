<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="AdminLogin.aspx.cs" Inherits="Admin_AdminLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style{
             width:50%;
        }
     
        .auto-style16 {
            text-align: center;
          
        }
        .auto-style17 {
            height: 36px;
        }
        .auto-style20 {
            width: 218px;
            height: 35px;
            color: #FFFFFF;
            font-size: x-large;
            
            background-color: #003399;
            text-align: center;
        }
        .auto-style22 {
            width: 218px;
            height: 41px;
        }
        .auto-style23 {
            height: 41px;
            text-align: center;
        }
        .auto-style24 {
            width: 218px;
            height: 28px;
            text-align: justify;
        }
     
        .auto-style25 {
            height: 36px;
            text-align: center;
        }
     
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="style">
        <tr>
            <td class="auto-style20" colspan="2"><strong>Admin Login</strong></td>
        </tr>
        <tr>
            <td class="auto-style25">Name:</td>
            <td class="auto-style17">
                <asp:TextBox ID="txtname" runat="server" Height="30px" Width="170px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style23">Password:</td>
            <td class="auto-style22">
                <asp:TextBox ID="txtpassword" runat="server" Height="30px" TextMode="Password" Width="170px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2" class="auto-style24">
                <br />
                &nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnlogin" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btnlogin_Click" Text="Login" Width="150px" />
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 <asp:Button ID="btncancel" runat="server" BackColor="#003399" ForeColor="White" Height="30px" Text="Cancel" Width="150PX" OnClick="btncancel_Click" />
            &nbsp;&nbsp;&nbsp;
            </td>
        </tr>
    </table>
</asp:Content>

