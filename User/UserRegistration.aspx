<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="UserRegistration.aspx.cs" Inherits="User_UserRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style8 {
        width: 70%;
        border: 1px solid #000000;
    }
    .auto-style9 {
        font-size: x-large;
        text-align: center;
    }
        .auto-style12 {
            font-size: x-large;
            width: 218px;
            height: 42px;
            text-align: center;
            background-color: #003399;
        }
        .auto-style13 {
            color: #FFFFFF;
            background-color: #003399;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="5" cellspacing="0" class="auto-style8">
    <tr>
        <td class="auto-style12" colspan="2"><strong><span class="auto-style13">User Registration</span></strong></td>
    </tr>
    <tr>
        <td class="auto-style3">User ID :</td>
        <td>
            <asp:TextBox ID="txtuserid" runat="server" Height="30px" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtuserid" ErrorMessage="*Please Enter Yuor UserID" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Name :</td>
        <td>
            <asp:TextBox ID="txtname" runat="server" Height="30px" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtname" ErrorMessage="*Please Enter Your Name" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Mobile No :</td>
        <td>
            <asp:TextBox ID="txtmobileno" runat="server" Height="30px" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtmobileno" ErrorMessage="*Please Enter Your Mobile Number" ForeColor="Red"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtmobileno" ErrorMessage="*Please Enter a Valid Mobile Number" ForeColor="Red" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Email :</td>
        <td>
            <asp:TextBox ID="txtemail" runat="server" Height="30px" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtemail" ErrorMessage="*Please Enter Your Email" ForeColor="Red"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtemail" ErrorMessage="*Please Enter Valid Email Address" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">City :</td>
        <td>
            <asp:DropDownList ID="drpcity" runat="server" Height="30px" Width="170px">
                <asp:ListItem>Sangli</asp:ListItem>
                <asp:ListItem>Tasgoan</asp:ListItem>
                <asp:ListItem>Vita</asp:ListItem>
                <asp:ListItem>Satara</asp:ListItem>
                <asp:ListItem>Dahiwadi</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="drpcity" ErrorMessage="*Please Select Your City" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Gender :</td>
        <td>
            <asp:RadioButton ID="rdmale" runat="server" GroupName="A" Text="Male" Width="85px" />
            <asp:RadioButton ID="rdfemale" runat="server" GroupName="A" Text="Female" Width="85px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Username :</td>
        <td>
            <asp:TextBox ID="txtusername" runat="server" Height="30px" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtusername" ErrorMessage="*Please EnterYour UserName" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Password :</td>
        <td>
            <asp:TextBox ID="txtpassword" runat="server" Height="30px" TextMode="Password" Width="170px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtpassword" ErrorMessage="*Please Enter Your Password" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">Conferm Password :</td>
        <td>
            <asp:TextBox ID="txtconfermpassword" runat="server" Height="30px" TextMode="Password" Width="170px"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtconfermpassword" ErrorMessage="*Password Must Be Same" ForeColor="Red"></asp:CompareValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3" colspan="2">
            <asp:Button ID="btnsubmit" runat="server" BackColor="#003399" ForeColor="White" Height="30px" Text="Submit" Width="180px" OnClick="Button1_Click1" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btncancel" runat="server" BackColor="#003399" ForeColor="White" Height="30px" Text="Cancel" Width="180px" OnClick="Button2_Click" />
        </td>
    </tr>
    <tr>
        <td colspan="2">
            &nbsp;</td>
    </tr>
</table>
</asp:Content>

