<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Contactus.aspx.cs" Inherits="User_Contactus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .contact-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: flex-start;
            padding: 20px;
            font-family: Arial, sans-serif;
        }
        .contact-left {
            display: flex;
            flex-direction: row;
            align-items: center;
            justify-content: space-between;
            flex: 1;
            max-width: 800px;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
            margin: 20px;
        }
        .contact-left img {
            max-width: 250px;
            border-radius: 10px;
        }
        .contact-form {
            flex: 1;
            padding-left: 20px;
        }
        .contact-form h2, .contact-info h2 {
            text-align: center;
            color: #333;
        }
        .contact-form label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        .contact-form input, .contact-form textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .contact-form button {
            width: 100%;
            padding: 10px;
            background: #007bff;
            border: none;
            color: white;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
            border-radius: 5px;
        }
        .contact-form button:hover {
            background: #0056b3;
        }
        .contact-info {
            flex: 1;
            max-width: 500px;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
            margin: 20px;
        }
        .contact-info p {
            font-size: 14px;
            color: #666;
            line-height: 1.5;
        }
        .contact-info a {
            color: #007bff;
            text-decoration: none;
        }
        .contact-info a:hover {
            text-decoration: underline;
        }
        .contact-header {
            text-align: center;
        }
        .contact-header img {
            max-width: 100%;
            height: auto;
        }
        .social-icons img {
            width: 30px;
            margin: 5px;
        }
        .auto-style13 {
            font-size: small;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact-header">
        <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/contactusheader.png" CssClass="auto-style13" />
    </div>
    <div class="contact-container">
        <div class="contact-left">
            <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/contactus.png" CssClass="auto-style13" />
            <div class="contact-form">
                <h2 class="auto-style13">Contact Us</h2>
                <label><span class="auto-style13">Enter Your Name</span></label>
                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" style="font-size: small"></asp:TextBox>
                
                <span class="auto-style13">&nbsp;
                
                </span>
                
                <label><span class="auto-style13">Email</span></label>
                <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" style="font-size: small"></asp:TextBox>
                
                <label><span class="auto-style13">Subject</span></label>
                <asp:TextBox ID="txtsubject" runat="server" CssClass="form-control" style="font-size: small"></asp:TextBox>
                
                <label><span class="auto-style13">Query</span></label>
                <asp:TextBox ID="txtquery" runat="server" CssClass="form-control" TextMode="MultiLine" style="font-size: small"></asp:TextBox>
                
                <asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="btn btn-primary" OnClick="btnsubmit_Click" style="font-size: small" />
            </div>
        </div>
        
        <div class="contact-info">
            <h2 class="auto-style13">Our Office</h2>
            <p><strong><span class="auto-style13">Address:</span></strong><span class="auto-style13"> Uttar Shiveji Nagar, College Corner, Sangli</span></p>
            <p class="auto-style13"><strong>Email:</strong> <a href="mailto:Pranavsalunkhe0207@gmail.com">Pranavsalunkhe0207@gmail.com</a></p>
            <p class="auto-style13"><strong>Email:</strong> <a href="mailto:Pranavjadhav130@gmail.com">Pranavjadhav130@gmail.com</a></p>
            <p><strong><span class="auto-style13">Contact No:</span></strong><span class="auto-style13"> 7350439539, 9766731706</span></p>
            <div class="social-icons">
                <asp:Image ID="Image5" runat="server" ImageUrl="~/Images/facebook.png" CssClass="auto-style13" />
                <asp:Image ID="Image6" runat="server" ImageUrl="~/Images/twitter.png" Height="32px" CssClass="auto-style13" />
                <asp:Image ID="Image7" runat="server" ImageUrl="~/Images/linkedin.png" CssClass="auto-style13" />
                <asp:Image ID="Image8" runat="server" ImageUrl="~/Images/instagram.png" CssClass="auto-style13" />
            </div>
        </div>
    </div>
</asp:Content>
