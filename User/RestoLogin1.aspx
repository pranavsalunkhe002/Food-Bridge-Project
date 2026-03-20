<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="RestoLogin1.aspx.cs" Inherits="User_RestoLogin1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        body {
            background: white;
            font-family: Arial, sans-serif;
        }

        .login-container {
            width: 100%;
            max-width: 400px;
            margin: 50px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            animation: fadeIn 1s ease-in-out;
        }

        .login-title {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 20px;
            color: inherit;
        }

        .login-input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: 0.3s;
        }

        .login-input:focus {
            border-color: #00c6ff;
            box-shadow: 0 0 5px rgba(0, 198, 255, 0.5);
        }

        .login-button {
            width: 100%;
            padding: 10px;
            background: linear-gradient(to right, #00c6ff, #0072ff);
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-button:hover {
            background: linear-gradient(to right, #0072ff, #00c6ff);
        }

        .register-link {
            display: inline-block;
            margin-top: 15px;
            color: #00c6ff;
            text-decoration: none;
            transition: 0.3s;
        }

        .register-link:hover {
            color: #005bb5;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .auto-style13 {
            display: inline-block;
            margin-top: 15px;
            color: #00c6ff;
            text-decoration: none;
            transition: 0.3s;
            font-size: small;
        }
        .auto-style14 {
            border-style: none;
            border-color: aqua;
            border-width: medium;
            width: 100%;
            padding: 10px;
            color: white;
            font-size: small;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }
        .auto-style15 {
            font-size: small;
        }
        .auto-style16 {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: 0.3s;
            font-size: small;
        }
        .auto-style17 {
            font-size: small;
            font-weight: bold;
            margin-bottom: 20px;
            color: inherit;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="login-container">
        <div class="auto-style17" style="color: black;">Restaurant Login</div>
        <asp:TextBox ID="txtusername" runat="server" CssClass="auto-style16" placeholder="Username"></asp:TextBox>
        <asp:TextBox ID="txtpassword" runat="server" CssClass="auto-style16" TextMode="Password" placeholder="Password"></asp:TextBox>
        <asp:Button ID="btnlogin" runat="server" CssClass="auto-style14" Text="Login" OnClick="btnlogin_Click" BackColor="Aqua" />
        <br class="auto-style15" />
        <br class="auto-style15" />
        <asp:Button ID="btncancel" runat="server" CssClass="auto-style14" Text="Cancel" OnClick="btncancel_Click" BackColor="Aqua" />
        <asp:HyperLink ID="HyperLink1" runat="server" CssClass="auto-style13" NavigateUrl="~/User/RestoRegistration.aspx">Create New Account</asp:HyperLink>
    </div>
</asp:Content>
