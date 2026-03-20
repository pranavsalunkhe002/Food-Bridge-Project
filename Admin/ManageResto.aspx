<%@ Page Title="Manage Restaurants" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageResto.aspx.cs" Inherits="Admin_ManageResto" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    
    <style>
        /* Page title */
        .page-title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 20px;
            color: #0056b3;
            animation: fadeIn 1s ease-in-out;
        }

        /* Container */
        .table-container {
            margin: 20px auto;
            padding: 20px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            animation: fadeIn 0.8s ease-in-out;
        }

        /* Table styling */
        .gridview-container {
            overflow-x: auto;
        }

        .gridview-container .table {
            border-collapse: collapse;
            width: 100%;
            text-align: center;
        }

        .gridview-container .table th {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            font-size: 16px;
        }

        .gridview-container .table tr:hover {
            background: #d1ecf1;
            transform: scale(1.02);
            transition: all 0.3s ease-in-out;
        }

        /* Button Styling */
        .btn-action {
            border: none;
            padding: 6px 12px;
            font-size: 14px;
            border-radius: 5px;
            transition: all 0.3s ease-in-out;
        }

        .btn-view {
            background: #28a745;
            color: white;
        }

        .btn-delete {
            background: #dc3545;
            color: white;
        }

        .btn-action:hover {
            transform: scale(1.05);
            opacity: 0.9;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .table-container {
                width: 95%;
                padding: 15px;
            }
            .gridview-container .table th, 
            .gridview-container .table td {
                font-size: 14px;
                padding: 8px;
            }
        }
    .auto-style17 {
        text-align: center;
        font-size: small;
        font-weight: normal;
        margin-bottom: 20px;
        color: #0056b3;
        animation: fadeIn 1s ease-in-out;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container mt-4">
        <h2 class="auto-style17"><strong>Manage Restaurants</strong></h2>

        <div class="table-container">
            <div class="gridview-container">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="RestoId"
                    DataSourceID="SqlDataSource1" AllowPaging="True" CssClass="table table-striped table-bordered"
                    OnSelectedIndexChanged="GridView1_SelectedIndexChanged" style="font-size: small">
                    <Columns>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnView" runat="server" CssClass="btn-action btn-view" Text="View" CommandName="Select"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="RestoId" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="Restoname" HeaderText="Restaurant Name" />
                        <asp:BoundField DataField="address" HeaderText="Address" />
                        <asp:BoundField DataField="email" HeaderText="Email" />
                        <asp:BoundField DataField="contactno" HeaderText="Contact No" />
                        <asp:BoundField DataField="contactper" HeaderText="Contact Person" />
                        <asp:BoundField DataField="usrname" HeaderText="Username" />
                        <asp:BoundField DataField="pasword" HeaderText="Password" />
                        <asp:BoundField DataField="image" HeaderText="Image URL" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnDelete" runat="server" CssClass="btn-action btn-delete" Text="Remove" CommandName="Delete"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination justify-content-center" />
                </asp:GridView>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT * FROM [RestoRegistration]"></asp:SqlDataSource>
    </div>
</asp:Content>
