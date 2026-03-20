<%@ Page Title="" Language="C#" MasterPageFile="~/Resturant/Restomasterpage.master" AutoEventWireup="true" CodeFile="AddMenuDatails.aspx.cs" Inherits="Resturant_AddMenuDatails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <table align="center" class="auto-style1">
        <tr>
            <td class="auto-style3" colspan="3" style="font-size: small; text-align: center;">Add Menu Details</td>
        </tr>
        <tr>
            <td class="auto-style3" style="height: 26px; width: 332px; font-size: small;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Menu ID</td>
            <td class="auto-style3" style="height: 26px; width: 599px">
                <asp:TextBox ID="txtmenuid" runat="server" Height="30px" Width="200px" Enabled="False" style="font-size: small"></asp:TextBox>
            </td>
            <td rowspan="7">
                <asp:Image ID="Image1" runat="server" Height="200px" Width="150px" style="font-size: small" />
                <br style="font-size: small" />
                <asp:FileUpload ID="FileUpload1" runat="server" BackColor="#CCFFFF" style="font-size: small" />
                <br style="font-size: small" />
                <span style="font-size: small">&nbsp;
                </span>
                <asp:Button ID="btnupload" runat="server" BackColor="Aqua" Height="35px" Text="Upload" Width="150px" OnClick="btnupload_Click" style="font-size: small" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="width: 332px; height: 40px; text-align: right; font-size: small;">Category Type&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; </td>
            <td class="auto-style3" style="width: 599px; height: 40px">
                <asp:DropDownList ID="drpcattype" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="type" DataValueField="type" Height="30px" Width="200px" style="font-size: small">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [type] FROM [Addcategory]"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="width: 332px; height: 40px; font-size: small;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Category Name &nbsp;&nbsp; </td>
            <td class="auto-style3" style="width: 599px; height: 40px">
                <asp:DropDownList ID="drpcatname" runat="server" DataSourceID="SqlDataSource2" DataTextField="catname" DataValueField="catname" Height="30px" Width="200px" style="font-size: small">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Addcategory] WHERE ([type] = @type2)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="drpcattype" Name="type2" PropertyName="SelectedValue" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="width: 332px; height: 40px; text-align: right; font-size: small;">&nbsp;Restaurant Name&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
            <td class="auto-style3" style="width: 599px; height: 40px">
                <asp:TextBox ID="txtrestoname" runat="server" Height="30px" Width="200px" Enabled="False" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="width: 332px; font-size: small;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Menu Name</td>
            <td class="auto-style3" style="width: 599px">
                <asp:TextBox ID="txtmenuname" runat="server" Height="30px" Width="200px" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="height: 29px; width: 332px; font-size: small;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Price</td>
            <td class="auto-style3" style="width: 599px; height: 29px">
                <asp:TextBox ID="txtprice" runat="server" Height="30px" Width="200px" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" style="width: 332px; font-size: small;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Description</td>
            <td class="auto-style3" style="width: 599px">
                <asp:TextBox ID="txtdesciption" runat="server" Height="50px" TextMode="MultiLine" Width="200px" style="font-size: small"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style3" colspan="3"><span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnaddnew" runat="server" BackColor="Aqua" Height="35px" Text="Add New" Width="150px" OnClick="btnaddnew_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnsave" runat="server" BackColor="Aqua" Height="35px" Text="Save" Width="100px" OnClick="btnsave_Click" style="margin-bottom: 0px; font-size: small;" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btnupdate" runat="server" BackColor="Aqua" Height="35px" Text="Update" Width="100px" OnClick="btnupdate_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btndelete" runat="server" BackColor="Aqua" Height="35px" Text="Delete" Width="100px" OnClick="btndelete_Click" style="font-size: small" />
                <span style="font-size: small">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btncancel" runat="server" BackColor="Aqua" Height="35px" Text="Cancel" Width="100px" OnClick="btncancel_Click" style="font-size: small" />
            </td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="menuid" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" style="font-size: small">
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="menuid" HeaderText="menuid" ReadOnly="True" SortExpression="menuid" />
                        <asp:BoundField DataField="cattype" HeaderText="cattype" SortExpression="cattype" />
                        <asp:BoundField DataField="catname" HeaderText="catname" SortExpression="catname" />
                        <asp:BoundField DataField="restoname" HeaderText="restoname" SortExpression="restoname" />
                        <asp:BoundField DataField="manuname" HeaderText="manuname" SortExpression="manuname" />
                        <asp:BoundField DataField="price" HeaderText="price" SortExpression="price" />
                        <asp:BoundField DataField="description" HeaderText="description" SortExpression="description" />
                        <asp:BoundField DataField="image" HeaderText="image" SortExpression="image" />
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
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Menudetails]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

