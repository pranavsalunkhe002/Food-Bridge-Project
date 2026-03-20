<%@ Page Title="Customer Complaints" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Complaints.aspx.cs" Inherits="Customer_Complaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Poppins', sans-serif;
        }

        .container {
            max-width: 900px;
            margin: auto;
            padding: 20px;
            animation: fadeIn 0.8s ease-in-out;
        }

        .complaint-box {
            background: #ffffff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0px 6px 12px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.7s ease-in-out;
        }

        .page-title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 20px;
            color: #343a40;
            animation: fadeIn 1s ease-in-out;
        }

        .form-label {
            font-weight: bold;
            color: #333;
        }

        .form-control {
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0px 0px 8px rgba(0, 123, 255, 0.5);
        }

        .btn-submit {
            background-color: #007bff;
            color: white;
            font-size: 1.2rem;
            border: none;
            padding: 10px;
            width: 100%;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        .info-text {
            font-size: 1.1rem;
            color: #555;
        }

        .image-container img {
            width: 100%;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
    .auto-style9 {
        --bs-text-opacity: 1;
        color: rgba(var(--bs-danger-rgb),var(--bs-text-opacity));
        font-size: small;
    }
    .auto-style10 {
        font-size: small;
    }
    .auto-style11 {
        font-size: small;
        color: #555;
    }
    .auto-style12 {
        --bs-text-opacity: 1;
        color: rgba(var(--bs-primary-rgb),var(--bs-text-opacity));
        font-size: small;
    }
    .auto-style13 {
        max-width: 100%;
        height: auto;
        font-size: small;
    }
    .auto-style14 {
        text-align: center;
        font-size: small;
        font-weight: bold;
        margin-bottom: 20px;
        color: #343a40;
        animation: fadeIn 1s ease-in-out;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container mt-4">
        <h2 class="auto-style14">Customer Complaints</h2>

        <div class="complaint-box">
            <div class="row">
                <div class="col-md-6">
                    <p class="info-text">
                        <span class="auto-style10">Please feel free to write if you have any complaints/queries.</span><br class="auto-style10" />
                        <span class="auto-style10">We care about the satisfaction of our customers.</span><br class="auto-style10" />
                        <span class="auto-style10">Contact our customer service team anytime.</span><br class="auto-style10" />
                        <span class="auto-style10">Our team is available </span> <strong><span class="auto-style10">24x7x365</span></strong><span class="auto-style10"> and will resolve your concerns instantly.
                    </span>
                    </p>
                    <div class="image-container">
                        <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/fast.jpg" CssClass="auto-style13" />
                    </div>
                </div>
                
                <div class="col-md-6">
                    <h4 class="auto-style12">Write Your Complaint</h4>
                    <p class="auto-style11">Here is an opportunity to share your experience with us...</p>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Name</span></label>
                        <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter your name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtname"
                            ErrorMessage="Name is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Address</span></label>
                        <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" placeholder="Enter your address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtaddress"
                            ErrorMessage="Address is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Mobile</span></label>
                        <asp:TextBox ID="txtmob" runat="server" CssClass="form-control" placeholder="Enter your mobile number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="txtmob"
                            ErrorMessage="Mobile number is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Email</span></label>
                        <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtemail"
                            ErrorMessage="Email is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Restaurant</span></label>
                        <asp:TextBox ID="txtrestoname" runat="server" CssClass="form-control" placeholder="Enter restaurant name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRestaurant" runat="server" ControlToValidate="txtrestoname"
                            ErrorMessage="Restaurant name is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label"><span class="auto-style10">Complaint</span></label>
                        <asp:TextBox ID="txtcompaslint" runat="server" CssClass="form-control" TextMode="MultiLine"
                            placeholder="Describe your complaint"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvComplaint" runat="server" ControlToValidate="txtcompaslint"
                            ErrorMessage="Complaint is required!" CssClass="auto-style9" Display="Dynamic" />
                    </div>

                    <div class="d-grid">
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit Complaint" CssClass="btn btn-submit" style="font-size: small" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
