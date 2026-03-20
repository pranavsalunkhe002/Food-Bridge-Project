<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="viewresto.aspx.cs" Inherits="Customer_viewresto" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">

        .auto-style11 {
            width: 80%;
        }
        .auto-style12 {
            width: 90%;
            border-left-style: solid;
            border-left-width: 1px;
            border-right: 1px solid #C0C0C0;
            border-top-style: solid;
            border-top-width: 1px;
            border-bottom: 1px solid #C0C0C0;
        }
        .auto-style8 {
            font-size: large;
        }
        .auto-style13 {
            width: 506px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="5" class="auto-style11">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:DataList ID="DataList1" runat="server" CellPadding="10" DataKeyField="RestoId" DataSourceID="SqlDataSource1">
                    <ItemTemplate>
                        <table align="center" cellpadding="4" class="auto-style12">
                            <tr>
                                <td rowspan="4">
                                    <asp:Image ID="Image1" runat="server" Height="179px" ImageUrl='<%# Eval("image") %>' Width="248px" />
                                </td>
                                <td class="auto-style13"><strong>
                                    <asp:Label ID="Label1" runat="server" CssClass="auto-style8" Text='<%# Eval("Restoname") %>'></asp:Label>
                                    </strong></td>
                            </tr>
                            <tr>
                                <td class="auto-style13">Address:
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("address") %>' Width="500px"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style13">Contact No:
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("contactno") %>'></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style13">
                                    <asp:Button ID="Button1" runat="server" BackColor="#FF9900" BorderStyle="None" CommandArgument='<%# Eval("Restoname") %>' ForeColor="White" Height="35px" Text="View More" Width="150px" OnClick="Button1_Click" />
                                </td>
                            </tr>
                        </table>
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [RestoRegistration]"></asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

