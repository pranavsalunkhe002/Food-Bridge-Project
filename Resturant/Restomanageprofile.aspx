<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="Restomanageprofile.aspx.cs" Inherits="Resturant_Restomanageprofile" %>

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
            max-width: 600px;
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

        /* Table Styling */
        .details-container {
            width: 100%;
            overflow-x: auto;
        }

        .details-container table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        .details-container th,
        .details-container td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .details-container th {
            background-color: #007bff;
            color: white;
        }

        .details-container tr:hover {
            background-color: #f8f9fa;
            transition: 0.3s ease-in-out;
        }

        /* Edit Button */
        .edit-button {
            background: #28a745;
            color: white;
            border: none;
            padding: 8px 12px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s ease-in-out;
            margin-top: 15px;
        }

        .edit-button:hover {
            background: #218838;
            transform: scale(1.05);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 100%;
                padding: 15px;
            }
        }
        .auto-style6 {
            font-size: small;
        }
        .auto-style7 {
            text-align: center;
            font-size: small;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
            border-bottom: 3px solid #007bff;
            margin-bottom: 15px;
        }
    </style>

    <div class="container">
        <div class="auto-style7">Manage Restaurant Profile</div>

        <div class="details-container">
            <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" CellPadding="4"
                DataKeyNames="RestoId" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" CssClass="auto-style6">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
                <EditRowStyle BackColor="#999999" />
                <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
                <Fields>
                    <asp:BoundField DataField="RestoId" HeaderText="Resto ID" ReadOnly="True" />
                    <asp:BoundField DataField="Restoname" HeaderText="Restaurant Name" />
                    <asp:BoundField DataField="address" HeaderText="Address" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="contactno" HeaderText="Contact No" />
                    <asp:BoundField DataField="contactper" HeaderText="Contact Person" />
                    <asp:BoundField DataField="usrname" HeaderText="Username" />
                    <asp:BoundField DataField="pasword" HeaderText="Password" />
                    <asp:BoundField DataField="image" HeaderText="Image" />
                    <asp:CommandField ShowEditButton="True" ButtonType="Button" EditText="Edit Profile" 
                        ControlStyle-CssClass="edit-button" />
                </Fields>
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            </asp:DetailsView>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT * FROM [RestoRegistration] WHERE ([Restoname] = @Restoname)"
            UpdateCommand="UPDATE [RestoRegistration] SET [Restoname]=@Restoname, [address]=@address, [email]=@email, 
            [contactno]=@contactno, [contactper]=@contactper, [usrname]=@usrname, [pasword]=@pasword, [image]=@image 
            WHERE [RestoId]=@RestoId">
            <SelectParameters>
                <asp:SessionParameter Name="Restoname" SessionField="rname" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
