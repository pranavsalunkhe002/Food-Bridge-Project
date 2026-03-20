<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="viewmenuuser.aspx.cs" Inherits="User_viewmenuuser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style11 {
            width: 90%;
            border-left-style: solid;
            border-left-width: 1px;
            border-right: 1px solid #C0C0C0;
            border-top-style: solid;
            border-top-width: 1px;
            border-bottom: 1px solid #C0C0C0;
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
        .auto-style13 {
            height: 14px;
        }
        .auto-style14 {
            margin-right: 2px;
        }
        .auto-style15 {
            width: 90%;
            border-left-style: solid;
            border-left-width: 1px;
            border-right: 1px solid #C0C0C0;
            border-top-style: solid;
            border-top-width: 1px;
            border-bottom: 1px solid #C0C0C0;
        .auto-style16 {
            width: 100%;
            border-style: solid;
            border-width: 1px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style11">
        <tr>
            <td colspan="2">
    <table align="center" class="auto-style8">
        <tr>
            <td class="auto-style15">
                <asp:DataList ID="DataList1" runat="server" DataKeyField="RestoId" DataSourceID="SqlDataSource1" CssClass="auto-style14">
                    <ItemTemplate>
                        <table align="center" class="auto-style12">
                            <tr>
                                <td rowspan="3">
                                    <asp:Image ID="Image2" runat="server" Height="180px" ImageUrl='<%# Eval("image") %>' Width="150px" />
                                </td>
                                <td class="auto-style13"><strong>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("Restoname") %>'></asp:Label>
                                    </strong></td>
                            </tr>
                            <tr>
                                <td>&nbsp;<asp:Label ID="Label5" runat="server" Text='<%# Eval("address") %>'></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>Contact No:<asp:Label ID="Label6" runat="server" Text='<%# Eval("contactno") %>'></asp:Label>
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
        </table>
            </td>
        </tr>
        <tr>
            <td>
                <asp:DataList ID="DataList2" runat="server" DataSourceID="SqlDataSource2">
                    <ItemTemplate>
                        <asp:Button ID="Button2" runat="server" CommandArgument='<%# Eval("catname") %>' OnClick="Button2_Click1" Text='<%# Eval("catname") %>' Width="250px" />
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
                        <table align="center" class="auto-style16">
                            <tr>
                                <td rowspan="5">
                                    <asp:Image ID="Image3" runat="server" Height="100px" ImageUrl='<%# Eval("image") %>' Width="100px" />
                                </td>
                                <td>
                                    <asp:Label ID="Label7" runat="server" Text='<%# Eval("manuname") %>'></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label8" runat="server" Text='<%# Eval("description") %>' Width="200px"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>Price :<asp:Label ID="Label9" runat="server" Text='<%# Eval("price") %>'></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Button ID="Button3" runat="server" Text="Add To Cart" OnClick="Button3_Click" CommandArgument='<%# Eval("menuid") %>' />
                                </td>
                            </tr>
                        </table>
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                <br />
                <br />
                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Menudetails] WHERE (([catname] = @catname) AND ([restoname] = @restoname))">
                    <SelectParameters>
                        <asp:SessionParameter Name="catname" SessionField="catname" Type="String" />
                        <asp:SessionParameter Name="restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

