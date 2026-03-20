<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="ViewComplaint.aspx.cs" Inherits="Resturant_ViewComplaint" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <style>
        /* General Styling */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            width: 90%;
            max-width: 900px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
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

        /* Header Styling */
        .title {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
            border-bottom: 3px solid #007bff;
            margin-bottom: 15px;
        }

        /* GridView Styling */
        .grid-container {
            width: 100%;
            overflow-x: auto;
        }

        .grid-container table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        .grid-container th,
        .grid-container td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .grid-container th {
            background-color: #007bff;
            color: white;
        }

        .grid-container tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .grid-container tr:hover {
            background-color: #e2e6ea;
            transition: 0.3s ease-in-out;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 100%;
                padding: 15px;
            }
        }
        .auto-style6 {
            text-align: center;
            font-size: small;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
            border-bottom: 3px solid #007bff;
            margin-bottom: 15px;
        }
        .auto-style7 {
            font-size: small;
        }
    </style>

    <div class="container">
        <div class="auto-style6">View Complaints</div>

        <div class="grid-container">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="name" DataSourceID="SqlDataSource1"
                CssClass="table" style="font-size: small">
                <Columns>
                    <asp:BoundField DataField="name" HeaderText="Name" ReadOnly="True" />
                    <asp:BoundField DataField="address" HeaderText="Address" />
                    <asp:BoundField DataField="mobile" HeaderText="Mobile" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="restaurant" HeaderText="Restaurant" />
                    <asp:BoundField DataField="complaint" HeaderText="Complaint" />
                </Columns>
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT * FROM [Complaint]">
            <SelectParameters>
                <asp:SessionParameter Name="restaurant" SessionField="rname" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
