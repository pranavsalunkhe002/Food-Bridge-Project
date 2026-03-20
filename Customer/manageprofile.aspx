<%@ Page Title="Manage Profile" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="manageprofile.aspx.cs" Inherits="Customer_manageprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Responsive Container */
        .profile-container {
            max-width: 600px;
            margin: auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        /* Styling for DetailsView */
        .profile-details {
            width: 100%;
        }

        .profile-details th {
            background-color: #0056b3;
            color: white;
            padding: 10px;
            text-align: left;
        }

        .profile-details td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        .edit-btn {
            display: block;
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            background-color: #007bff;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s ease-in-out;
        }

        .edit-btn:hover {
            background-color: #0056b3;
        }

        /* Responsive Design */
        @media (max-width: 600px) {
            .profile-container {
                padding: 15px;
            }

            .profile-details th, .profile-details td {
                font-size: 14px;
                padding: 8px;
            }

            .edit-btn {
                font-size: 14px;
            }
        }
        .auto-style10 {
            width: 100%;
            font-size: small;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="profile-container">
        <h3 class="auto-style9">Manage Profile</h3>
        <asp:DetailsView ID="DetailsView1" runat="server" CssClass="auto-style10" AutoGenerateRows="False" CellPadding="4" 
            DataKeyNames="UserID" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
            
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
            <EditRowStyle BackColor="#999999" />
            <FieldHeaderStyle BackColor="#0056b3" Font-Bold="True" ForeColor="white" />
            <FooterStyle BackColor="#0056b3" ForeColor="White" Font-Bold="True" />
            <HeaderStyle BackColor="#0056b3" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle ForeColor="#333333" BackColor="#F7F6F3" />

            <Fields>
                <asp:BoundField DataField="UserID" HeaderText="User ID" ReadOnly="True" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="MobileNo" HeaderText="Mobile No" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="City" HeaderText="City" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" />
                <asp:BoundField DataField="Username" HeaderText="Username" />
                <asp:BoundField DataField="Password" HeaderText="Password" />
                <asp:CommandField ShowEditButton="True" ButtonType="Button" EditText="Edit Profile" ControlStyle-CssClass="edit-btn" />
            </Fields>
        </asp:DetailsView>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            SelectCommand="SELECT DISTINCT * FROM [UserRegistration] WHERE ([Username] = @Username)"
            UpdateCommand="UPDATE [UserRegistration] SET [Name]=@Name, [MobileNo]=@MobileNo, [Email]=@Email, [City]=@City, 
                           [Gender]=@Gender, [Username]=@Username, [Password]=@Password WHERE [UserID]=@UserID">
            
            <SelectParameters>
                <asp:SessionParameter Name="Username" SessionField="cuser" Type="String" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="Name" />
                <asp:Parameter Name="MobileNo" />
                <asp:Parameter Name="Email" />
                <asp:Parameter Name="City" />
                <asp:Parameter Name="Gender" />
                <asp:Parameter Name="Username" />
                <asp:Parameter Name="Password" />
                <asp:Parameter Name="UserID" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
