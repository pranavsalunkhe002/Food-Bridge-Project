<%@ Page Title="View Enquiry" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ViewEnquiry.aspx.cs" Inherits="Admin_ViewEnquiry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        /* Page Title */
        .page-title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 20px;
            animation: fadeIn 1s ease-in-out;
        }

        /* Table Container */
        .table-container {
            margin-top: 20px;
            animation: fadeInUp 1s ease-in-out;
        }

        /* GridView Customization */
        .gridview-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .gridview-container th {
            background-color: #007bff;
            color: white;
            padding: 10px;
            text-align: center;
        }

        .gridview-container td {
            padding: 10px;
            text-align: center;
            background-color: #fff;
            border-bottom: 1px solid #ddd;
        }

        /* Table Row Hover Effect */
        .gridview-container tr:hover {
            background-color: #f1f1f1;
            transition: background 0.3s ease-in-out;
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 20px;
        }

        /* Fade-in Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive Design */
        @media screen and (max-width: 768px) {
            .page-title {
                font-size: 1.5rem;
            }

            .gridview-container th, .gridview-container td {
                font-size: 14px;
                padding: 8px;
            }
        }
    .auto-style17 {
        text-align: center;
        font-size: small;
        font-weight: bold;
        animation: fadeIn 1s ease-in-out;
        margin-bottom: 20px;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container mt-4">
        <h2 class="auto-style17">View Enquiries</h2>
        
        <div class="table-container gridview-container">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered" DataKeyNames="Username" DataSourceID="SqlDataSource1" style="font-size: small; font-weight: bold">
                <Columns>
                    <asp:BoundField DataField="Username" HeaderText="Username" ReadOnly="True" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="Subject" HeaderText="Subject" />
                    <asp:BoundField DataField="Message" HeaderText="Message" />
                </Columns>
                <PagerStyle CssClass="pagination" />
            </asp:GridView>
        </div>
        
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Enquiry]"></asp:SqlDataSource>
    </div>
</asp:Content>
