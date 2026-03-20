<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminLog.aspx.cs" Inherits="Admin_AdminLog" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login</title>
    <style>
        body {
            background-image: url('../Images/login-page-background-.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        
        .login-container {
            width: 90%;
            max-width: 400px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 10px;
            text-align: center;
            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
            animation: fadeIn 1s ease-in-out;
        }

        .login-container img {
            width: 100px;
            height: 100px;
        }

        .login-container h2 {
            margin: 10px 0;
            font-size: 24px;
        }

        .input-field {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
            transition: border 0.3s ease-in-out;
        }

        .input-field:focus {
            border-color: #007bff;
            box-shadow: 0 0 10px rgba(0, 123, 255, 0.3);
        }

        .error-message {
            color: red;
            font-size: 14px;
            text-align: left;
            display: block;
            margin-top: -8px;
            margin-bottom: 10px;
        }

        .btn {
            width: 100px;
            padding: 10px;
            margin: 10px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
        }

        .btn-login {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #0056b3, #00408a);
            transform: scale(1.05);
        }

        .btn-cancel {
            background: linear-gradient(135deg, #dc3545, #a71d2a);
            color: white;
        }

        .btn-cancel:hover {
            background: linear-gradient(135deg, #a71d2a, #801018);
            transform: scale(1.05);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 500px) {
            .login-container {
                width: 90%;
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <img src="../Images/admin_login%20-%20Copy.jfif" alt="Admin Login" />
            <h2>Admin Login</h2>
            
            <asp:TextBox ID="txtname" runat="server" CssClass="input-field" placeholder="Admin Name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtname" ErrorMessage="Admin Name is required." CssClass="error-message" Display="Dynamic" />

            <asp:TextBox ID="txtpass" runat="server" CssClass="input-field" TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtpass" ErrorMessage="Password is required." CssClass="error-message" Display="Dynamic" />
            
            <br />

            <asp:Button ID="btnlogin" runat="server" OnClick="btnlogin_Click" Text="Login" CssClass="btn btn-login" />
            <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-cancel" />
        </div>
    </form>
</body>
</html>
