<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageProduct.aspx.cs" Inherits="Admin_ManageProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style17 {
        width: 100%;
        border-style: solid;
        border-width: 1px;
    }
    .auto-style18 {
        font-size: x-large;
        color: #FFFFFF;
        text-align: center;
        background-color: #003399;
    }
    .auto-style20 {
        width: 171px;
    }
    .auto-style21 {
        height: 23px;
        width: 171px;
    }
    .auto-style22 {
        width: 80%;
        border-style: solid;
        border-width: 1px;
    }
    .auto-style23 {
        width: 562px;
    }
    .auto-style24 {
        height: 23px;
        width: 562px;
    }
    .auto-style25 {
        font-size: large;
        text-align: center;
        color: #FFFFFF;
        background-color: #003399;
    }
    .auto-style26 {
        width: 134px;
    }
    .auto-style27 {
        background-color: #003399;
    }
    .auto-style28 {
        text-align: center;
    }
        .auto-style29 {
            width: 171px;
            height: 40px;
        }
        .auto-style30 {
            width: 562px;
            height: 40px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style17">
    <tr>
        <td class="auto-style18" colspan="3"><strong>Manage Product</strong></td>
    </tr>
    <tr>
        <td class="auto-style20">Product Id :</td>
        <td class="auto-style23">
            <asp:TextBox ID="txtproductid" runat="server" Height="30px" Width="170px" Enabled="False"></asp:TextBox>
        </td>
        <td rowspan="5">
            <asp:Image ID="Image1" runat="server" Height="117px" />
            <asp:FileUpload ID="FileUpload1" runat="server" />
            <br />
            <asp:Button ID="btnupload" runat="server" CssClass="auto-style27" ForeColor="White" Height="30px" Text="Upload" Width="100px" OnClick="btnupload_Click" />
        </td>
    </tr>
    <tr>
        <td class="auto-style20">Product Category :</td>
        <td class="auto-style23">
            <asp:DropDownList ID="drpproductcategory" runat="server" DataSourceID="SqlDataSource1" DataTextField="Name" DataValueField="Name" Height="30px" Width="170px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Category]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="auto-style21">Product Name :</td>
        <td class="auto-style24">
            <asp:TextBox ID="txtproductname" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style29">Product Price :</td>
        <td class="auto-style30">
            <asp:TextBox ID="txtproductprice" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style20">Product Stock :</td>
        <td class="auto-style23">
            <asp:TextBox ID="txtproductstock" runat="server" Height="30px" Width="170px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style20">Product Specification :</td>
        <td class="auto-style23">
            <asp:Panel ID="Panel1" runat="server">
                <table align="center" class="auto-style22">
                    <tr>
                        <td class="auto-style25" colspan="3"><strong>Product Specification</strong></td>
                    </tr>
                    <tr>
                        <td class="auto-style26">Specification Id :</td>
                        <td>
                            <asp:TextBox ID="txtspecificationid" runat="server" Height="25px" Width="120px" Enabled="False"></asp:TextBox>
                        </td>
                        <td rowspan="3">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SpeciID" DataSourceID="SqlDataSource2" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                                <Columns>
                                    <asp:CommandField ShowSelectButton="True" />
                                    <asp:BoundField DataField="SpeciID" HeaderText="SpeciID" ReadOnly="True" SortExpression="SpeciID" />
                                    <asp:BoundField DataField="ProdID" HeaderText="ProdID" SortExpression="ProdID" />
                                    <asp:BoundField DataField="SpeciName" HeaderText="SpeciName" SortExpression="SpeciName" />
                                    <asp:BoundField DataField="SpeciValue" HeaderText="SpeciValue" SortExpression="SpeciValue" />
                                </Columns>
                            </asp:GridView>
                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [ProductSpecification]"></asp:SqlDataSource>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style26">Specification Name :</td>
                        <td>
                            <asp:TextBox ID="txtspecificationname" runat="server" Height="25px" Width="120px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style26">Specification Values :</td>
                        <td>
                            <asp:TextBox ID="txtspecificationvalues" runat="server" Height="25px" Width="120px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3"><strong>
                            <asp:Button ID="btnadd" runat="server" CssClass="auto-style27" ForeColor="White" Height="30px" OnClick="btnadd_Click" Text="Add" Width="130px" />
                            </strong></td>
                    </tr>
                </table>
            </asp:Panel>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style28" colspan="3">
            <asp:Button ID="btnaddnew" runat="server" Height="30px" Text="Add New" Width="120px" CssClass="auto-style27" ForeColor="White" OnClick="btnaddnew_Click" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnsave" runat="server" Height="30px" OnClick="btnsave_Click" Text="Save" Width="120px" CssClass="auto-style27" ForeColor="White" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="update" runat="server" Height="30px" Text="Update" Width="120px" OnClick="update_Click" CssClass="auto-style27" ForeColor="White" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btndelete" runat="server" Height="30px" Text="Delete" Width="120px" OnClick="btndelete_Click" CssClass="auto-style27" ForeColor="White" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btncancel" runat="server" Height="30px" Text="Cancel" Width="120px" OnClick="btncancel_Click" CssClass="auto-style27" ForeColor="White" />
        </td>
    </tr>
    <tr>
        <td colspan="3">
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="ProdID" DataSourceID="SqlDataSource3" OnSelectedIndexChanged="GridView2_SelectedIndexChanged">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="ProdID" HeaderText="ProdID" ReadOnly="True" SortExpression="ProdID" />
                    <asp:BoundField DataField="ProdCategory" HeaderText="ProdCategory" SortExpression="ProdCategory" />
                    <asp:BoundField DataField="ProdName" HeaderText="ProdName" SortExpression="ProdName" />
                    <asp:BoundField DataField="ProdPrice" HeaderText="ProdPrice" SortExpression="ProdPrice" />
                    <asp:BoundField DataField="ProdStock" HeaderText="ProdStock" SortExpression="ProdStock" />
                    <asp:BoundField DataField="ProdImage" HeaderText="ProdImage" SortExpression="ProdImage" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [ManageProduct]"></asp:SqlDataSource>
        </td>
    </tr>
</table>
</asp:Content>

