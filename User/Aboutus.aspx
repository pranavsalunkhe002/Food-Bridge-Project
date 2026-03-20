<%@ Page Title="About Us - Food Delivery" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Aboutus.aspx.cs" Inherits="User_Aboutus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f8ff;
        }

        .hero {
            background-image: url('~/Images/food-hero.jpg');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 100px 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        .hero h1 {
            font-size: 50px;
            margin-bottom: 20px;
            font-weight: bold;
        }

        .hero p {
            font-size: 20px;
            max-width: 800px;
            margin: 0 auto;
            line-height: 1.8;
        }

        .hero .cta-button {
            margin-top: 20px;
            background-color: #007bff;
            color: white;
            padding: 15px 30px;
            font-size: 18px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .hero .cta-button:hover {
            background-color: #0056b3;
        }

        .section {
            text-align: center;
            padding: 60px 20px;
            background: white;
            margin: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        .section h2 {
            font-size: 36px;
            color: #007bff;
            margin-bottom: 20px;
        }

        .section p {
            font-size: 18px;
            max-width: 800px;
            margin: 0 auto;
            color: #555;
            line-height: 1.6;
        }

        .partners {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            margin-top: 40px;
        }

        .partner-logo {
            width: 150px;
            height: auto;
            transition: transform 0.3s ease;
        }

        .partner-logo:hover {
            transform: scale(1.1);
        }

        .footer {
            background-color: #00274d;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .auto-style11 {
            color: aqua;
        }
        .auto-style13 {
            margin-left: 0px;
            margin-top: 0px;
        }
        .auto-style14 {
            font-size: small;
        }
        </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="section">
        <h2 class="auto-style14">
            <asp:Image ID="Image1" runat="server" CssClass="auto-style13" Height="528px" ImageUrl="~/Images/Aaboutus.png" />
        </h2>
        <h2 class="auto-style14">About Us</h2>
        <p class="auto-style14">&nbsp;</p>
        <p class="auto-style14">FoodBridge is dedicated to providing seamless food delivery services, partnering with the best restaurants to bring delicious meals straight to your door. Whether you're craving fast food, gourmet dishes, or healthy meals, we've got you covered.</p>
        <p class="auto-style14">Our mission is to make quality food accessible to everyone, ensuring that you receive fresh and tasty meals delivered on time. With our user-friendly platform, ordering food has never been easier!</p>
    </div>

    <div class="section">
        <h2 class="auto-style14">Why Choose Us?</h2>
        <p class="auto-style14">- Wide selection of restaurants and cuisines.</p>
        <p class="auto-style14">- Fast and reliable delivery service.</p>
        <p class="auto-style14">- Secure payment options.</p>
        <p class="auto-style14">- 24/7 customer support to assist you.</p>
    </div>

    <div class="footer">
        <p class="auto-style14">&copy; 2025 FoodBridge. All Rights Reserved.</p>
    </div>
</asp:Content>
