<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="User_Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">

        .login-container {
            width: 350px;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            margin: 50px auto;
            font-family: 'Arial', sans-serif;
        }

        .login-title {
            font-size: 28px;
            color: #003399;
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
        }

        .login-label {
            font-size: 16px;
            color: #003399;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .login-input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 16px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        .login-button {
            width: 150px;
            height: 40px;
            background-color: #003399;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin-bottom: 20px;
            transition: background-color 0.3s;
        }

        .create-account-link {
            color: #003399;
            text-align: center;
            display: block;
            font-size: 16px;
            text-decoration: none;
            margin-top: 10px;
        }

        .auto-style11 {
            padding: 10px;
        }
        .auto-style13 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            width: 150px;
            height: 40px;
            background-color: #003399;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            font-size: small;
            margin-bottom: 20px;
            transition: background-color 0.3s;
        }
        .auto-style14 {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: small;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }
        .auto-style15 {
            width: 100%;
            font-size: small;
            padding: 10px;
        }
        .auto-style16 {
            font-size: small;
            color: #003399;
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="login-container">
        <div class="auto-style16">
            User Login</div>
        <form>
            <table>
                <tr>
                    <td class="auto-style15">User Name</td>
                </tr>
                <tr>
                    <td>
                        <asp:TextBox ID="txtusername" runat="server" CssClass="auto-style14" placeholder="Enter your username"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style15">Password</td>
                </tr>
                <tr>
                    <td>
                        <asp:TextBox ID="txtpassword" runat="server" CssClass="auto-style14" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td style="text-align:center;">
                        <asp:Button ID="btnlogin" runat="server" CssClass="auto-style13" Text="Login" OnClick="btnlogin_Click" />
                    </td>
                </tr>
                <tr>
                    <td style="text-align:center;">
                        <asp:Button ID="btncancel" runat="server" CssClass="auto-style13" Text="Cancel" OnClick="btncancel_Click" />
                    </td>
                </tr>
                <tr>
                    <td style="text-align:center;">
                        <asp:HyperLink ID="HyperLink1" runat="server" CssClass="create-account-link" NavigateUrl="~/User/UserRegistration.aspx">Create New Account</asp:HyperLink>
                    </td>
                </tr>
            </table>
        </form>
    </div>
</asp:Content>

