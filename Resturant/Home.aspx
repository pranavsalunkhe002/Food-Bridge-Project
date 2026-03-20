<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Resturant_Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <!-- WOW Slider CSS & JS -->
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.theme.default.min.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>

    <style>
        /* Centering and styling */
        .slider-container {
            max-width: 1024px;
            margin: auto;
            padding: 20px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            background: #fff;
            animation: fadeIn 0.7s ease-in-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Adjusting image size */
        .owl-carousel img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            border-radius: 8px;
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .owl-carousel img {
                height: 250px;
            }
        }
    </style>

    <div class="slider-container">
        <div class="owl-carousel">
            <img src="../Images/resto4.jpg" alt="Restaurant">
            <img src="../Images/about%20us.png" alt="About Us">
            <img src="../Images/south%20indian%20dish.jpg" alt="South Indian Dish">
            <img src="../Images/soup.jpg" alt="Soup">
        </div>
    </div>

    <script>
        $(document).ready(function () {
            $(".owl-carousel").owlCarousel({
                items: 1,
                loop: true,
                autoplay: true,
                autoplayTimeout: 3000,
                animateOut: 'fadeOut',
                dots: true
            });
        });
    </script>
</asp:Content>
