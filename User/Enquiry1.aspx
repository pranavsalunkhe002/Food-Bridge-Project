<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Enquiry1.aspx.cs" Inherits="User_Enquiry1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .enquiry-container {
            max-width: 500px;
            background: white;
            padding: 20px;
            margin: 50px auto;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            animation: fadeIn 1s ease-in-out;
            background: linear-gradient(135deg, #a7e8f7, #c6f7ff);
        }
        .enquiry-header {
            text-align: center;
            font-size: 24px;
            color: #fff;
            background: linear-gradient(135deg, #6ec6f9, #a7e8f7);
            padding: 15px;
            border-radius: 8px 8px 0 0;
            font-weight: bold;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
            transition: all 0.3s ease-in-out;
        }
        .form-control:focus {
            border-color: #6ec6f9;
            box-shadow: 0 0 10px rgba(110, 198, 249, 0.3);
        }
        .button-container {
            text-align: center;
            margin-top: 20px;
        }
        .btn {
            background: linear-gradient(135deg, #6ec6f9, #a7e8f7);
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.2s ease-in-out, background 0.3s;
        }
        .btn:hover {
            background: linear-gradient(135deg, #5ab2e0, #91dff3);
            transform: scale(1.05);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @media (max-width: 600px) {
            .enquiry-container {
                width: 90%;
                margin: 20px auto;
            }
        }
        .auto-style13 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            color: white;
            padding: 10px 20px;
            font-size: small;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.2s ease-in-out, background 0.3s;
        }
        .auto-style14 {
            font-size: small;
        }
        .auto-style15 {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: small;
            transition: all 0.3s ease-in-out;
        }
        .auto-style16 {
            text-align: center;
            font-size: small;
            color: #fff;
            padding: 15px;
            border-radius: 8px 8px 0 0;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="enquiry-container">
        <div class="auto-style16">Enquiry</div>
        
        <div class="form-group">
            <label for="txtname"><span class="auto-style14">Name</span></label>
            <asp:TextBox ID="txtname" runat="server" CssClass="auto-style15"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtname" ErrorMessage="Name is required." ForeColor="Red" Display="Dynamic" CssClass="auto-style14" />
        </div>
        
        <div class="form-group">
            <label for="txtemail"><span class="auto-style14">Email</span></label>
            <asp:TextBox ID="txtemail" runat="server" CssClass="auto-style15" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtemail" ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic" CssClass="auto-style14" />
        </div>
        
        <div class="form-group">
            <label for="txtsubject"><span class="auto-style14">Subject</span></label>
            <asp:TextBox ID="txtsubject" runat="server" CssClass="auto-style15"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtsubject" ErrorMessage="Subject is required." ForeColor="Red" Display="Dynamic" CssClass="auto-style14" />
        </div>
        
        <div class="form-group">
            <label for="txtmessage"><span class="auto-style14">Message</span></label>
            <asp:TextBox ID="txtmessage" runat="server" CssClass="auto-style15" TextMode="MultiLine" Rows="4"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtmessage" ErrorMessage="Message is required." ForeColor="Red" Display="Dynamic" CssClass="auto-style14" />
        </div>
        
        <div class="button-container">
            <asp:Button ID="btnsubmit" runat="server" CssClass="auto-style13" OnClick="btnsubmit_Click" Text="Submit" />
            <asp:Button ID="btncancel" runat="server" CssClass="auto-style13" OnClick="btncancel_Click" Text="Cancel" />
        </div>
    </div>
</asp:Content>
