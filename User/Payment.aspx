<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="User_Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style11 {
            width: 100%;
        }
        .auto-style12 {
            text-align: center;
            font-size: x-large;
            height: 39px;
        }
        .auto-style13 {
            height: 26px;
        }
        .auto-style14 {
            height: 29px;
        }
        .auto-style15 {
            height: 38px;
        }
        .auto-style16 {
            width: 565px;
            font-size: small;
        }
        .auto-style17 {
            height: 29px;
            width: 565px;
            font-size: small;
        }
        .auto-style18 {
            height: 26px;
            width: 565px;
        }
        .auto-style19 {
            font-size: small;
        }
        .auto-style20 {
            height: 26px;
            width: 565px;
            font-size: small;
        }
        .auto-style21 {
            text-align: right;
            font-size: small;
            height: 39px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style11">
        <tr>
            <td class="auto-style21" colspan="2"><strong>Payment</strong></td>
        </tr>
        <tr>
            <td class="auto-style16">Payment ID</td>
            <td>
                <asp:TextBox ID="txtpayid" runat="server" CssClass="auto-style19"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style17">Order ID</td>
            <td class="auto-style14">
                <asp:TextBox ID="txtordid" runat="server" CssClass="auto-style19"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style16">Customer Name</td>
            <td>
                <asp:TextBox ID="txtcustname" runat="server" CssClass="auto-style19"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style16">Payment Date</td>
            <td>
                <asp:TextBox ID="txtpaydate" runat="server" CssClass="auto-style19"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style20">Total Amount</td>
            <td class="auto-style13"><span class="auto-style19">Rs.</span><asp:Label ID="lbltotamount" runat="server" Text="Label" CssClass="auto-style19"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style16">Payment Mode</td>
            <td><span class="auto-style19">&nbsp;&nbsp;&nbsp;
                </span>
                <asp:RadioButton ID="rdcod" runat="server" GroupName="P" Text="COD" AutoPostBack="True" OnCheckedChanged="rdcod_CheckedChanged" CssClass="auto-style19" />
                <span class="auto-style19">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:RadioButton ID="rdpayonline" runat="server" GroupName="P" Text="Online Payment" OnCheckedChanged="rdpayonline_CheckedChanged" AutoPostBack="True" CssClass="auto-style19" />
                <span class="auto-style19">&nbsp;&nbsp;
                </span>
                <asp:RadioButton ID="rdupi" runat="server"  Text="UPI" OnCheckedChanged="rdupi_CheckedChanged" GroupName="P" AutoPostBack="True" CssClass="auto-style19" />
            </td>
        </tr>
        <tr>
            <td class="auto-style18">
                <asp:Panel ID="Panel4" runat="server" CssClass="auto-style19">
                    <table align="center" class="auto-style11">
                        <tr>
                            <td class="auto-style14">Bank Name</td>
                            <td class="auto-style14">
                                <asp:DropDownList ID="drpbank" runat="server">
                                    <asp:ListItem>State Bank Of India</asp:ListItem>
                                    <asp:ListItem>Bank Of India</asp:ListItem>
                                    <asp:ListItem>Bank Od Baroda</asp:ListItem>
                                    <asp:ListItem>Yes Bank</asp:ListItem>
                                    <asp:ListItem>HDFC Bank</asp:ListItem>
                                    <asp:ListItem>ICICI Bank</asp:ListItem>
                                    <asp:ListItem>Bank Of Maharastra</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td>Card No</td>
                            <td>
                                <asp:TextBox ID="txtcardno" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style14">CVV No</td>
                            <td class="auto-style14">
                                <asp:TextBox ID="txtcvv" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style14">Expiry Date</td>
                            <td class="auto-style14">
                                <asp:TextBox ID="txtexp" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
                        </tr>
                    </table>
                </asp:Panel>
            </td>
            <td class="auto-style13">
                <asp:Panel ID="Panel3" runat="server" CssClass="auto-style19">
                    <asp:Panel ID="Panel2" runat="server">
                        <asp:Image ID="Image1" runat="server" Width="120px" ImageUrl="~/Images/myqr.jpg" />
                    </asp:Panel>
                </asp:Panel>
            </td>
        </tr>
        <tr>
            <td colspan="2" class="auto-style15"><span class="auto-style19">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    </span>
                                    <asp:Button ID="btnpaynow" runat="server" Text="Pay Now" OnClick="btnpaynow_Click" CssClass="auto-style19" />
                                <span class="auto-style19">&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnbill" runat="server" Text="Print Bill" CssClass="auto-style19" />
            </td>
        </tr>
    </table>
</asp:Content>

