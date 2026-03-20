<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="ProcessOrder.aspx.cs" Inherits="Resturant_ProcessOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <style>
        /* General Page Styling */
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            animation: fadeIn 0.5s ease-in-out;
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

        /* Page Title */
        .title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
            border-bottom: 2px solid #007bff;
            margin-bottom: 15px;
        }

        /* GridView Styling */
        .grid-container {
            overflow-x: auto;
        }

        .grid-container table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .grid-container th,
        .grid-container td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .grid-container th {
            background-color: #007bff;
            color: white;
        }

        .grid-container tr:hover {
            background-color: #f1f1f1;
            transition: 0.3s;
        }

        /* Order Details */
        .order-details {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
            justify-content: center;
            margin-top: 20px;
        }

        .order-info {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 16px;
        }

        .order-info label {
            font-weight: bold;
            color: #007bff;
        }

        /* Status Update Section */
        .status-section {
            text-align: center;
            margin-top: 20px;
            padding: 15px;
            background: #f9f9f9;
            border-radius: 8px;
            box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
        }

        .status-section select {
            padding: 8px;
            font-size: 16px;
            border-radius: 5px;
            border: 1px solid #ccc;
            cursor: pointer;
        }

        .update-btn {
            background: #28a745;
            color: white;
            border: none;
            padding: 10px 15px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .update-btn:hover {
            background: #218838;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .order-details {
                flex-direction: column;
                text-align: center;
            }
        }
        .auto-style6 {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: small;
        }
        .auto-style7 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            background: #28a745;
            color: white;
            padding: 10px 15px;
            font-size: small;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }
        .auto-style8 {
            font-size: small;
        }
        .auto-style9 {
            text-align: center;
            font-size: small;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
            border-bottom: 2px solid #007bff;
            margin-bottom: 15px;
        }
    </style>

    <div class="container">
        <div class="auto-style9">Process Order</div>

        <div class="grid-container">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="OrdID"
                DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                CssClass="grid-view" style="font-size: small">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="OrdID" HeaderText="OrdID" ReadOnly="True" />
                    <asp:BoundField DataField="Custname" HeaderText="Customer Name" />
                    <asp:BoundField DataField="Address" HeaderText="Address" />
                    <asp:BoundField DataField="City" HeaderText="City" />
                    <asp:BoundField DataField="Pin" HeaderText="Pin Code" />
                    <asp:BoundField DataField="OrdContact" HeaderText="Contact" />
                    <asp:BoundField DataField="OrdDate" HeaderText="Order Date" />
                    <asp:BoundField DataField="OrdStatus" HeaderText="Order Status" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount" />
                    <asp:BoundField DataField="RestaurantName" HeaderText="Restaurant" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT * FROM [Order] WHERE ([RestaurantName] = @RestaurantName)">
                <SelectParameters>
                    <asp:SessionParameter Name="RestaurantName" SessionField="rname" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>

        <div class="status-section">
            <div class="auto-style6">
                <label>Order ID:</label>
                <asp:Label ID="lbloid" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="order-info">
                <label><span class="auto-style8">Order Status:</span></label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="auto-style8">
                    <asp:ListItem>In Process</asp:ListItem>
                    <asp:ListItem>Dispatch</asp:ListItem>
                    <asp:ListItem>Delivered</asp:ListItem>
                    <asp:ListItem>Canceled</asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Button ID="btnupload" runat="server" CssClass="auto-style7" Text="Update"
                OnClick="btnupload_Click" />
        </div>

        <div class="order-details">
            <div class="auto-style6">
                <label>Customer:</label>
                <asp:Label ID="lblcustname" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>Address:</label>
                <asp:Label ID="lbladdress" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>City:</label>
                <asp:Label ID="lblcity" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>Pin Code:</label>
                <asp:Label ID="lblpin" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>Contact:</label>
                <asp:Label ID="lblodrcontact" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>Order Date:</label>
                <asp:Label ID="lblorddate" runat="server" Text="Label"></asp:Label>
            </div>
            <div class="auto-style6">
                <label>Total Amount:</label>
                <asp:Label ID="lblammount" runat="server" Text="Label"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>
