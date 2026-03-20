<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="AddCategory.aspx.cs" Inherits="Resturant_AddCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <table align="center" class="auto-style1" style="height: 284px">
        <tr>
            <td class="auto-style3" colspan="2" style="font-size: small; height: 50px">Add Category</td>
            <td class="auto-style3" style="font-size: small; height: 50px">&nbsp;</td>
            <td class="auto-style3" style="font-size: small; text-align: left;" rowspan="7">
                <br />
                <br />
                <br />
                <br />
                <br />
                <br />
                <br />
                <br />
                <br />
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="font-size: small">Category ID</td>
            <td class="auto-style3" style="width: 476px">
                <asp:TextBox ID="txtcatid" runat="server" Height="30px" Width="200px" Enabled="False" style="font-size: small"></asp:TextBox>
            </td>
            <td class="auto-style3" style="width: 476px" rowspan="5">
                <span style="font-size: small">&nbsp;
                </span>
                <br style="font-size: small" />
                <br style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;
                &nbsp;&nbsp;
                </span>
                <br style="font-size: small" />
                <br style="font-size: small" />
                <br style="font-size: small" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="font-size: small">Restaurant Name</td>
            <td class="auto-style3" style="width: 476px">
                <asp:TextBox ID="txtrestoname" runat="server" Height="30px" Width="200px" Enabled="False" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="height: 42px; font-size: small;">Menu Type</td>
            <td class="auto-style3" style="width: 476px; height: 42px;">
                <asp:DropDownList ID="drpmenutype" runat="server" Height="35px" Width="200px" style="font-size: small">
                    <asp:ListItem>Vegetarian</asp:ListItem>
                    <asp:ListItem>Non-Vegeterian</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="height: 29px; font-size: small;">Category Name</td>
            <td class="auto-style3" style="height: 29px; width: 476px">
                <asp:TextBox ID="txtcatname" runat="server" Height="30px" Width="200px" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" colspan="2" style="height: 65px">
                <asp:Button ID="btnaddnew" runat="server" BackColor="Aqua" Height="35px" Text="Add New" Width="100px" OnClick="btnaddnew_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnsave" runat="server" BackColor="Aqua" Height="35px" Text="Save" Width="100px" OnClick="btnsave_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnupdate" runat="server" BackColor="Aqua" Height="35px" Text="Update" Width="100px" OnClick="btnupdate_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btndelete" runat="server" BackColor="Aqua" Height="35px" Text="Delete" Width="100px" OnClick="btndelete_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btncancel" runat="server" BackColor="Aqua" Height="35px" Text="Cancel" Width="100px" OnClick="btncancel_Click" style="font-size: small" />
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="catid" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" AllowSorting="True" style="font-size: small">
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    <Columns>
                        <asp:BoundField DataField="catid" HeaderText="catid" ReadOnly="True" SortExpression="catid" />
                        <asp:BoundField DataField="restoname" HeaderText="restoname" SortExpression="restoname" />
                        <asp:BoundField DataField="type" HeaderText="type" SortExpression="type" />
                        <asp:BoundField DataField="catname" HeaderText="catname" SortExpression="catname" />
                    </Columns>
                    <EditRowStyle BackColor="#999999" />
                    <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                    <SortedAscendingCellStyle BackColor="#E9E7E2" />
                    <SortedAscendingHeaderStyle BackColor="#506C8C" />
                    <SortedDescendingCellStyle BackColor="#FFFDF8" />
                    <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Addcategory] WHERE ([restoname] = @restoname)">
                    <SelectParameters>
                        <asp:SessionParameter Name="restoname" SessionField="rname" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
            <td style="font-size: small">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>

