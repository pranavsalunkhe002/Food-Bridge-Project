<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageCustomer.aspx.cs" Inherits="Admin_ManageCustomer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Container for the table */
        .customer-container {
            max-width: 90%;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            animation: fadeIn 0.8s ease-in-out;
        }

        /* Table styling */
        .gridview-container {
            width: 100%;
            overflow-x: auto;
        }

        /* GridView customization */
        .styled-gridview {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
        }

        .styled-gridview th, .styled-gridview td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        .styled-gridview th {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            font-size: 16px;
        }

        .styled-gridview tr:nth-child(even) {
            background: #f2f2f2;
        }

        .styled-gridview tr:hover {
            background: #d1ecf1;
            transform: scale(1.02);
            transition: all 0.3s ease-in-out;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .customer-container {
                width: 95%;
                padding: 15px;
            }

            .styled-gridview th, .styled-gridview td {
                font-size: 14px;
                padding: 8px;
            }
        }
    .auto-style17 {
        font-size: small;
    }
    .auto-style18 {
        width: 100%;
        border-collapse: collapse;
        text-align: center;
        font-size: small;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="customer-container">
        <h2 style="text-align: center; color: #0056b3;" class="auto-style17">Manage Customers</h2>

        <div class="gridview-container">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="UserID" DataSourceID="SqlDataSource1" 
                AllowPaging="True" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" CssClass="auto-style18">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:BoundField DataField="UserID" HeaderText="User ID" ReadOnly="True" SortExpression="UserID" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="MobileNo" HeaderText="Mobile No" SortExpression="MobileNo" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                    <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                    <asp:BoundField DataField="Username" HeaderText="Username" SortExpression="Username" />
                    <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [UserRegistration]"></asp:SqlDataSource>
        </div>
    </div>
</asp:Content>
