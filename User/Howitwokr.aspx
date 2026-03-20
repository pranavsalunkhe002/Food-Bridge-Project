<%@ Page Title="How It Works" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Howitwokr.aspx.cs" Inherits="User_Howitwokr" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" />
    <style type="text/css">
        .auto-style13 {
            font-size: small;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row align-items-center">
            <div class="col-md-6 text-center">
                <asp:Image ID="Image2" runat="server" CssClass="img-fluid rounded shadow" ImageUrl="~/Images/step1 - Copy.png" style="font-size: small" />
            </div>
            <div class="col-md-6">
                <h2 class="auto-style13">How It Works</h2>
                <p class="auto-style13">
                    Our online food ordering website connects users with hundreds of restaurants in Chennai and Delhi. 
                    Browse various menus and place an order for your favorite local dishes. 
                    We offer a wide variety of delicious foods with customer ratings and reviews.
                </p>
                <p class="auto-style13">
                    Ordering online is easy! Simply browse restaurants, choose your preferred items, and select 
                    delivery or pickup. Payment can be made via credit card, debit card, or cash, with a percentage 
                    going to the restaurant.
                </p>

                <h4 class="auto-style13">Steps to Order Food:</h4>
                <ul class="list-group">
                    <li class="auto-style13">✅ Customers place an order at their favorite restaurant.</li>
                    <li class="auto-style13">✅ Restaurants receive and confirm the order.</li>
                    <li class="auto-style13">✅ Customers get confirmation details.</li>
                    <li class="auto-style13">✅ The restaurant prepares and processes the order.</li>
                    <li class="auto-style13">✅ Food is delivered by the restaurant or a third-party service.</li>
                </ul>
            </div>
        </div>
    </div>
</asp:Content>
