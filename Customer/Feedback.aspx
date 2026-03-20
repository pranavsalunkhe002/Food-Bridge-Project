<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="Customer_Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style8 {
            font-size: x-large;
            background-color: #003399;
        }
        .auto-style9 {
            color: #FFFFFF;
            background-color: #003399;
        }
        .auto-style10 {
            width: 432px;
        }
        .auto-style11 {
            background-color: #003399;
        }
        .auto-style12 {
            font-weight: bold;
            background-color: #003399;
        }
        .auto-style13 {
            width: 432px;
            height: 40px;
        }
        .auto-style14 {
            height: 40px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style1">
        <tr>
            <td class="auto-style8" colspan="2"><strong><span class="auto-style9">FeedBack</span></strong></td>
        </tr>
        <tr>
            <td class="auto-style10">Name :</td>
            <td>
                <asp:TextBox ID="txt" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style10">Email :</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style10">Mobile Number:</td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style13">Rating :</td>
            <td class="auto-style14">
                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/Images/Star.gif" OnClick="ImageButton1_Click" />
                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/Images/Star.gif" OnClick="ImageButton2_Click" style="width: 17px" />
                <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/Images/Star.gif" OnClick="ImageButton3_Click" />
                <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/Images/Star.gif" OnClick="ImageButton4_Click" style="height: 17px" />
                <asp:ImageButton ID="ImageButton5" runat="server" ImageUrl="~/Images/Star.gif" OnClick="ImageButton5_Click" />
                <br />
                <asp:Label ID="btnlabel" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style10">Message :</td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:Button ID="btnsubmit" runat="server" CssClass="auto-style11" ForeColor="White" Height="30px" Text="Submit" Width="150px" />
&nbsp;&nbsp;&nbsp;&nbsp; <strong>
                <asp:Button ID="btncancel" runat="server" CssClass="auto-style12" ForeColor="White" Height="30px" Text="Cancel" Width="150px" />
                </strong></td>
        </tr>
    </table>
</asp:Content>

