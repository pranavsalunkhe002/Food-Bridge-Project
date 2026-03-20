<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="ViewMenu.aspx.cs" Inherits="Customer_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style8 {
            width: 90%;
            border-left-style: solid;
            border-left-width: 1px;
            border-right: 1px solid #C0C0C0;
            border-top-style: solid;
            border-top-width: 1px;
            border-bottom: 1px solid #C0C0C0;
        }
        .auto-style9 {
            width: 100%;
            border-style: solid;
            border-width: 2px;
        }
        .auto-style10 {
            width: 9px;
        }
        .auto-style11 {
            height: 28px;
        }
        .auto-style12 {
            width: 310px;
        }
    .auto-style13 {
        margin-right: 0px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style8">
        <tr>
            <td colspan="2">
                <asp:DataList ID="DataList1" runat="server" DataKeyField="RestoId" DataSourceID="SqlDataSource1" CssClass="auto-style13">
                    <ItemTemplate>
                        <table align="center" class="auto-style8">
                            <tr>
                                <td rowspan="3">
                                    <asp:Image ID="Image1" runat="server" Height="180px" ImageUrl='<%# Eval("image") %>' Width="250px" />
                                </td>
                                <td><strong>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Restoname") %>'></asp:Label>
                                    </strong></td>
                            </tr>
                            <tr>
                                <td>Address:
                                    <br />
                                    &nbsp;&nbsp;&nbsp;
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("address") %>' Width="500px"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>Contact No:<asp:Label ID="Label3" runat="server" Text='<%# Eval("contactno") %>'></asp:Label>
                                </td>
                            </tr>
                        </table>
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [RestoRegistration] WHERE ([Restoname] = @Restoname)">
                    <SelectParameters>
                        <asp:SessionParameter Name="Restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style12">
                <asp:DataList ID="DataList2" runat="server" DataSourceID="SqlDataSource2" OnSelectedIndexChanged="DataList2_SelectedIndexChanged">
                    <ItemTemplate>
                        <asp:Button ID="Button2" runat="server" CommandArgument='<%# Eval("catname") %>' OnClick="Button2_Click" Text='<%# Eval("catname") %>' Width="250px" />
                        <br />
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [catname] FROM [Addcategory] WHERE ([restoname] = @restoname)">
                    <SelectParameters>
                        <asp:SessionParameter Name="restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
            <td>
                <asp:DataList ID="DataList3" runat="server" DataKeyField="menuid" DataSourceID="SqlDataSource3" RepeatColumns="2" RepeatDirection="Horizontal" Width="200px">
                    <ItemTemplate>
                        <br />
                        <table align="center" class="auto-style9">
                            <tr>
                                <td class="auto-style10" rowspan="2">
                                    <asp:Image ID="Image2" runat="server" Height="80px" ImageUrl='<%# Eval("image") %>' Width="80px" />
                                </td>
                                <td class="auto-style11">
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("manuname") %>'></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("description") %>' Width="200px"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td class="auto-style10">&nbsp;Price:<asp:Label ID="Label7" runat="server" Text='<%# Eval("price") %>'></asp:Label>
                                </td>
                                <td>
                                    <asp:Button ID="Button1" runat="server" BackColor="#FF0066" ForeColor="White" Text="Add To Cart" OnClick="Button1_Click" CommandArgument='<%# Eval("menuid") %>' />
                                </td>
                            </tr>
                        </table>
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Menudetails] WHERE (([catname] = @catname) AND ([restoname] = @restoname))">
                    <SelectParameters>
                        <asp:SessionParameter Name="catname" SessionField="catname" Type="String" />
                        <asp:SessionParameter Name="restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

