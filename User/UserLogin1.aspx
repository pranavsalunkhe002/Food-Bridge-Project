<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="UserLogin1.aspx.cs" Inherits="User_UserLogin1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Responsive styling */
        .login-container {
            max-width: 400px;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            margin: 50px auto;
            font-family: 'Arial', sans-serif;
            text-align: center;
            animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-title {
            font-size: 24px;
            color: #003399;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .login-label {
            font-size: 14px;
            color: #003399;
            font-weight: bold;
            text-align: left;
            display: block;
            margin-bottom: 5px;
        }

        .login-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .login-input:focus {
            border-color: #003399;
            outline: none;
        }

        .login-button {
            width: 100%;
            padding: 10px;
            background-color: #003399;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.3s;
            margin-top: 10px;
        }

        .login-button:hover {
            background-color: #0056b3;
        }

        .create-account-link {
            color: #003399;
            font-size: 14px;
            text-decoration: none;
            margin-top: 15px;
            display: inline-block;
        }

        .create-account-link:hover {
            text-decoration: underline;
        }
        .auto-style13 {
            color: #003399;
            font-size: small;
            text-decoration: none;
            margin-top: 15px;
            display: inline-block;
        }
        .auto-style14 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            width: 100%;
            padding: 10px;
            background-color: #003399;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            font-size: small;
            transition: background-color 0.3s;
            margin-top: 10px;
        }
        .auto-style15 {
            font-size: small;
        }
        .auto-style17 {
            font-size: small;
            color: #003399;
            font-weight: bold;
            text-align: left;
            display: block;
            margin-bottom: 5px;
        }
        .auto-style18 {
            font-size: small;
            color: #003399;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .auto-style19 {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: small;
            transition: border-color 0.3s;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="login-container">
        <div class="auto-style18">User Login</div>
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="true" ShowSummary="false" DisplayMode="BulletList" />
        <table>
            <tr>
                <td class="auto-style17">User Name</td>
            </tr>
            <tr>
                <td>
                    <asp:TextBox ID="txtusername" runat="server" CssClass="auto-style19" placeholder="Enter your username" Width="350px"></asp:TextBox>
                    <br />
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtusername" ErrorMessage="Username is required" ForeColor="Red" Display="Dynamic" CssClass="auto-style15" />
                </td>
            </tr>
            <tr>
                <td class="auto-style17">Password</td>
            </tr>
            <tr>
                <td>
                    <asp:TextBox ID="txtpassword" runat="server" CssClass="auto-style19" TextMode="Password" placeholder="Enter your password" Width="350px"></asp:TextBox>
                    <br />
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtpassword" ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic" CssClass="auto-style15" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Button ID="btnlogin" runat="server" CssClass="auto-style14" Text="Login" OnClick="btnlogin_Click" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Button ID="btncancel" runat="server" CssClass="auto-style14" Text="Cancel" OnClick="btncancel_Click" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:HyperLink ID="HyperLink1" runat="server" CssClass="auto-style13" NavigateUrl="~/User/UserRegistration.aspx">Create New Account</asp:HyperLink>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>