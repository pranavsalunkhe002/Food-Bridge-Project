<%@ Page Title="Order History" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="OrderHistory.aspx.cs" Inherits="Customer_OrderHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Container for better spacing */
        .order-container {
            max-width: 900px;
            margin: auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        /* GridView Styling */
        .order-grid {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 10px;
            animation: fadeIn 0.8s ease-in-out;
        }

        .order-grid th {
            background-color: #007bff;
            color: white;
            padding: 12px;
            text-align: left;
        }

        .order-grid td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            transition: background 0.3s ease-in-out;
        }

        .order-grid tr:hover {
            background-color: #f1f1f1;
            transform: scale(1.02);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .order-container {
                padding: 15px;
            }

            .order-grid th, .order-grid td {
                font-size: 14px;
                padding: 8px;
            }
        }

        /* Fade In Animation */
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
        .auto-style10 {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 10px;
            animation: fadeIn 0.8s ease-in-out;
            font-size: small;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="order-container">
        <h3 class="auto-style9">Order History</h3>
        
        <asp:GridView ID="GridView1" runat="server" CssClass="auto-style10" AutoGenerateColumns="False" DataKeyNames="OrdID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="OrdID" HeaderText="Order ID" ReadOnly="True" />
                <asp:BoundField DataField="Custname" HeaderText="Customer Name" />
                <asp:BoundField DataField="Address" HeaderText="Address" />
                <asp:BoundField DataField="City" HeaderText="City" />
                <asp:BoundField DataField="Pin" HeaderText="PIN" />
                <asp:BoundField DataField="OrdContact" HeaderText="Contact" />
                <asp:BoundField DataField="OrdDate" HeaderText="Order Date" />
                <asp:BoundField DataField="OrdStatus" HeaderText="Status" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount" DataFormatString="{0:C}" />
                <asp:BoundField DataField="RestaurantName" HeaderText="Restaurant Name" />
            </Columns>
        </asp:GridView>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            SelectCommand="SELECT * FROM [Order] WHERE ([OrdStatus] = @OrdStatus)">
            <SelectParameters>
                <asp:Parameter DefaultValue="Delivered" Name="OrdStatus" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
