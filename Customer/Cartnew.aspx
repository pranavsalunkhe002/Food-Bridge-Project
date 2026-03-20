<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Cartnew.aspx.cs" Inherits="Customer_Cartnew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">

    .auto-style22 {
        font-size: small;
    }
        .auto-style8 {
            width: 100%;
        }
        .auto-style25 {
            font-size: small;
            height: 23px;
        }
        .auto-style20 {
            width: 112px;
        }
        .auto-style24 {
        width: 112px;
        font-size: small;
    }
        .auto-style21 {
            height: 38px;
            width: 112px;
        font-size: small;
    }
        .auto-style17 {
            height: 38px;
        }
        .auto-style16 {
            margin-bottom: 0px;
        font-size: small;
    }
        .auto-style23 {
        height: 38px;
        font-size: small;
    }
        .auto-style18 {
        width: 221px;
        height: 29px;
        font-size: small;
    }
        .auto-style19 {
            height: 29px;
        }
        .auto-style14 {
            height: 51px;
        }
        .auto-style15 {
            text-align: left;
        font-size: small;
    }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <strong>
    <br class="auto-style22" /><span class="auto-style22">Cart Details</span></strong><br class="auto-style22" />
    <table align="center" class="auto-style8">
        <tr>
            <td class="auto-style25" colspan="2"><strong>Order Details</strong></td>
            <td class="auto-style12" rowspan="11">
                <table align="center" class="auto-style8">
                    <tr>
                        <td colspan="2"><strong><span class="auto-style22">Delivery Details</span></strong><span class="auto-style22"></td>
                    </tr>
                    <tr>
                        <td class="auto-style20">Name</span></td>
                        <td>
                            <asp:TextBox ID="txtdelname" runat="server" CssClass="auto-style22"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style24">City</td>
                        <td>
                            <asp:TextBox ID="txtdelcity" runat="server" CssClass="auto-style22"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style24">Address</td>
                        <td>
                            <asp:TextBox ID="txtdeladd" runat="server" CssClass="auto-style22"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style24">Pin</td>
                        <td>
                            <asp:TextBox ID="txtdelpin" runat="server" CssClass="auto-style22"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style21">Contact No</td>
                        <td class="auto-style17">
                            <asp:TextBox ID="txtdelcontact" runat="server" CssClass="auto-style16"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2"><span class="auto-style22"></td>
                    </tr>
                    <tr>
                        <td class="auto-style20">
                            </span></td>
                    </tr>
                    <tr>
                        <td class="auto-style17" colspan="2">
                            <asp:Button ID="btnplaceorder" runat="server" Text="Place Order" OnClick="Button3_Click" CssClass="auto-style22" />
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style23" colspan="2">&nbsp;</td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="auto-style18">Order ID</td>
            <td class="auto-style19">
                <asp:TextBox ID="txtorderid" runat="server" CssClass="auto-style22"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style10">Order Date</td>
            <td>
                <asp:TextBox ID="txtorderdate" runat="server" CssClass="auto-style22"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style18">Customer Name&nbsp;&nbsp; </td>
            <td class="auto-style19">
                <asp:TextBox ID="txtcustname" runat="server" CssClass="auto-style22"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style18">Restaurant Name</td>
            <td class="auto-style19">
                <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource4" DataTextField="restoname" DataValueField="restoname" AutoPostBack="True" CssClass="auto-style22">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT distinct[restoname] FROM [Cart] WHERE ([username] = @username)">
                    <SelectParameters>
                        <asp:SessionParameter Name="username" SessionField="cuser" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSource3" runat="server"></asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [restoname] FROM [Cart] WHERE ([restoname] = @restoname)">
                    <SelectParameters>
                        <asp:SessionParameter Name="restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style22" colspan="2"><strong>Cart Details</strong></td>
        </tr>
        <tr>
            <td class="auto-style14" colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" CssClass="auto-style22" >
                    <Columns>
                        <asp:BoundField DataField="restoname" HeaderText="restoname" SortExpression="restoname" />
                        <asp:BoundField DataField="Catname" HeaderText="Catname" SortExpression="Catname" />
                        <asp:BoundField DataField="Menuid" HeaderText="Menuid" SortExpression="Menuid" />
                        <asp:BoundField DataField="username" HeaderText="username" SortExpression="username" />
                        <asp:BoundField DataField="Price" HeaderText="Price" SortExpression="Price" />
                        <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" >
                                    <asp:ListItem>Select Qty</asp:ListItem>
                                    <asp:ListItem>1</asp:ListItem>
                                    <asp:ListItem>2</asp:ListItem>
                                    <asp:ListItem>3</asp:ListItem>
                                    <asp:ListItem>4</asp:ListItem>
                                    <asp:ListItem>5</asp:ListItem>
                                    <asp:ListItem>6</asp:ListItem>
                                    <asp:ListItem>7</asp:ListItem>
                                    <asp:ListItem>8</asp:ListItem>
                                    <asp:ListItem>9</asp:ListItem>
                                    <asp:ListItem>10</asp:ListItem>
                                    <asp:ListItem>11</asp:ListItem>
                                    <asp:ListItem>12</asp:ListItem>
                                    <asp:ListItem>13</asp:ListItem>
                                    <asp:ListItem>14</asp:ListItem>
                                    <asp:ListItem>15</asp:ListItem>
                                </asp:DropDownList>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Total">
                            <ItemTemplate>
                                <asp:Label ID="lbltotal" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Cart] WHERE (([username] = @username) AND ([restoname] = @restoname))">
                    <SelectParameters>
                        <asp:SessionParameter Name="username" SessionField="cuser" Type="String" />
                        <asp:ControlParameter ControlID="DropDownList2" Name="restoname" PropertyName="SelectedValue" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style9"></td>
        </tr>
        <caption class="auto-style22">
        <td class="auto-style11"></td>
        <td class="auto-style9"></td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:Button ID="btntotamount" runat="server" Text="Total Amount" OnClick="Button1_Click" CssClass="auto-style22" />
                <span class="auto-style22">&nbsp; </span><strong><span class="auto-style22">Rs</span></strong>.<asp:Label ID="lblgrandtotal" runat="server" Text="Label" CssClass="auto-style22"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style15" colspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
        </tr>
        <tr>
            <td colspan="2" class="auto-style22">&nbsp;</td>
        </tr>
    </table>
</asp:Content>

