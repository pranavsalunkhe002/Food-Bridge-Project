<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ProcessOrder.aspx.cs" Inherits="Admin_ProcessOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* General Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }

        .page-container {
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        .title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            color: #333;
            padding: 10px 0;
        }

        /* GridView Styles */
        .grid-container {
            overflow-x: auto;
        }

        .grid-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .grid-container th, .grid-container td {
            padding: 10px;
            text-align: left;
            border: 1px solid #ddd;
        }

        .grid-container th {
            background-color: #007bff;
            color: white;
        }

        .grid-container tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        /* Order Status Section */
        .order-status-container {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: center;
            background: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }

        .order-status-container label, .order-status-container select, .order-status-container button {
            margin: 5px 10px;
        }

        .order-status-container select {
            padding: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .order-status-container button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 8px 15px;
            cursor: pointer;
            border-radius: 5px;
            transition: background 0.3s ease-in-out;
        }

        .order-status-container button:hover {
            background-color: #218838;
        }

        /* Responsive Design */
        @media screen and (max-width: 768px) {
            .order-status-container {
                flex-direction: column;
                text-align: center;
            }

            .grid-container th, .grid-container td {
                font-size: 14px;
            }

            .title {
                font-size: 1.5rem;
            }
        }
    .auto-style17 {
        font-size: small;
    }
    .auto-style18 {
        text-align: center;
        font-size: small;
        font-weight: bold;
        color: #333;
        padding: 10px 0;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-container">
        <div class="auto-style18">Process Order</div>

        <!-- GridView -->
        <div class="grid-container">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="OrdID" 
                DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                CssClass="gridview" CellPadding="4" ForeColor="#333333" GridLines="None" style="font-size: small">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="OrdID" HeaderText="OrdID" ReadOnly="True" SortExpression="OrdID" />
                    <asp:BoundField DataField="Custname" HeaderText="Custname" SortExpression="Custname" />
                    <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                    <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                    <asp:BoundField DataField="Pin" HeaderText="Pin" SortExpression="Pin" />
                    <asp:BoundField DataField="OrdContact" HeaderText="OrdContact" SortExpression="OrdContact" />
                    <asp:BoundField DataField="OrdDate" HeaderText="OrdDate" SortExpression="OrdDate" />
                    <asp:BoundField DataField="OrdStatus" HeaderText="OrdStatus" SortExpression="OrdStatus" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="TotalAmount" SortExpression="TotalAmount" />
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#007bff" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#E9E7E2" />
                <SortedAscendingHeaderStyle BackColor="#506C8C" />
                <SortedDescendingCellStyle BackColor="#FFFDF8" />
                <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
            </asp:GridView>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT * FROM [Order]"></asp:SqlDataSource>

        <!-- Order Status Update -->
        <div class="order-status-container">
            <label><span class="auto-style17">Order ID:</span></label>
            <asp:Label ID="lbloid" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>

            <label><span class="auto-style17">Order Status:</span></label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="auto-style17">
                <asp:ListItem>In Process</asp:ListItem>
                <asp:ListItem>Dispatch</asp:ListItem>
                <asp:ListItem>Delivered</asp:ListItem>
                <asp:ListItem>Canceled</asp:ListItem>
            </asp:DropDownList>

            <asp:Button ID="btnupload" runat="server" BackColor="Aqua" Text="Update" Width="120px" OnClick="btnupload_Click" CssClass="auto-style17" />
        </div>

        <!-- Order Details -->
        <div class="order-status-container">
            <asp:Label ID="lblcustname" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lbladdress" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lblcity" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lblpin" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lblodrcontact" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lblorddate" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
            <span class="auto-style17">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </span>
            <asp:Label ID="lblammount" runat="server" Text="Label" CssClass="auto-style17"></asp:Label>
        </div>
    </div>
</asp:Content>
