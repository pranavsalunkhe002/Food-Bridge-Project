<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="Customer_Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Overall Page Styling */
        .payment-container {
            max-width: 600px;
            margin: 30px auto;
            padding: 20px;
            background: white;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            animation: fadeIn 0.8s ease-in-out;
        }

        /* Form Header */
        .payment-header {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
        }

        /* Input Fields */
        .form-group {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .form-group label {
            font-weight: bold;
            color: #444;
        }

        .form-group input, .form-group select {
            width: 60%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: all 0.3s ease-in-out;
        }

        .form-group input:focus, .form-group select:focus {
            border-color: #007bff;
            box-shadow: 0px 0px 5px rgba(0, 123, 255, 0.5);
        }

        /* Radio Buttons */
        .radio-group {
            display: flex;
            justify-content: space-between;
            margin: 10px 0;
        }

        /* Buttons */
        .button-group {
            text-align: center;
            margin-top: 20px;
        }

        .button-group button {
            padding: 10px 20px;
            margin: 5px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
        }

        .btn-primary {
            background-color: #007bff;
            color: white;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .btn-secondary {
            background-color: #28a745;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #218838;
        }

        /* QR Code */
        .qr-container {
            text-align: center;
            margin-top: 15px;
        }

        /* Fade In Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .auto-style10 {
            background-color: white;
            color: white;
            font-size: small;
        }
        .auto-style11 {
            text-align: center;
            font-size: small;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
        }
        .auto-style13 {
            color: white;
            font-size: small;
            background-color: #36c1bb;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="payment-container">
        <div class="auto-style11">Payment</div>

        <div class="form-group">
            <label><span class="auto-style9">Payment ID:</span></label>
            <asp:TextBox ID="txtpayid" runat="server" Enabled="False" CssClass="auto-style9"></asp:TextBox>
        </div>

        <div class="form-group">
            <label><span class="auto-style9">Order ID:</span></label>
            <asp:TextBox ID="txtordid" runat="server" Enabled="False" CssClass="auto-style9"></asp:TextBox>
        </div>

        <div class="form-group">
            <label><span class="auto-style9">Customer Name:</span></label>
            <asp:TextBox ID="txtcustname" runat="server" Enabled="False" CssClass="auto-style9"></asp:TextBox>
        </div>

        <div class="form-group">
            <label><span class="auto-style9">Payment Date:</span></label>
            <asp:TextBox ID="txtpaydate" runat="server" CssClass="auto-style9"></asp:TextBox>
        </div>

        <div class="form-group">
            <label><span class="auto-style9">Total Amount:</span></label><span class="auto-style9">
            Rs. </span> <asp:Label ID="lbltotamount" runat="server" Text="Label" CssClass="auto-style9"></asp:Label>
        </div>

        <div class="form-group">
            <label><span class="auto-style9">Payment Mode:</span></label>
            <div class="radio-group">
                <asp:RadioButton ID="rdcod" runat="server" GroupName="P" Text="COD" AutoPostBack="True" OnCheckedChanged="rdcod_CheckedChanged" CssClass="auto-style9" />
                <asp:RadioButton ID="rdpayonline" runat="server" GroupName="P" Text="Online Payment" AutoPostBack="True" OnCheckedChanged="rdpayonline_CheckedChanged" CssClass="auto-style9" />
                <asp:RadioButton ID="rdupi" runat="server" Text="UPI" GroupName="P" AutoPostBack="True" OnCheckedChanged="rdupi_CheckedChanged" CssClass="auto-style9" />
            </div>
        </div>

        <asp:Panel ID="Panel4" runat="server" CssClass="auto-style9">
            <div class="form-group">
                <label>Bank Name:</label>
                <asp:DropDownList ID="drpbank" runat="server">
                    <asp:ListItem>State Bank Of India</asp:ListItem>
                    <asp:ListItem>Bank Of India</asp:ListItem>
                    <asp:ListItem>Bank Of Baroda</asp:ListItem>
                    <asp:ListItem>Yes Bank</asp:ListItem>
                    <asp:ListItem>HDFC Bank</asp:ListItem>
                    <asp:ListItem>ICICI Bank</asp:ListItem>
                    <asp:ListItem>Bank Of Maharashtra</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label>Card No:</label>
                <asp:TextBox ID="txtcardno" runat="server">0</asp:TextBox>
            </div>

            <div class="form-group">
                <label>CVV No:</label>
                <asp:TextBox ID="txtcvv" runat="server">0</asp:TextBox>
            </div>

            <div class="form-group">
                <label>Expiry Date:</label>
                <asp:TextBox ID="txtexp" runat="server">-</asp:TextBox>
            </div>
        </asp:Panel>

        <div class="qr-container">
            <asp:Panel ID="Panel3" runat="server" CssClass="auto-style9">
                <asp:Panel ID="Panel2" runat="server">
                    <asp:Image ID="Image1" runat="server" Width="120px" ImageUrl="~/Images/myqr.jpg" />
                </asp:Panel>
            </asp:Panel>
        </div>

        <div class="button-group">
            <asp:Button ID="btnpaynow" runat="server" Text="Pay Now" CssClass="auto-style13" OnClick="btnpaynow_Click" Height="48px" />
        </div>
    </div>
</asp:Content>
