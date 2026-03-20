<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Category.aspx.cs" Inherits="Admin_Category" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style15 {
            width: 70%;
            border: 1px solid #000000;
        }
        .auto-style16 {
            font-size: x-large;
            text-align: center;
        }
        .auto-style17 {
            text-align: center;
        }
        .auto-style18 {
            font-size: x-large;
            width: 218px;
            height: 46px;
            color: #FFFFFF;
            text-align: center;
            background-color: #003399;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="auto-style15">
        <tr>
            <td class="auto-style18" colspan="2"><strong>Category</strong></td>
        </tr>
        <tr>
            <td class="auto-style17">Category ID:</td>
            <td class="auto-style17">
                <asp:TextBox ID="txtcatid" runat="server" Enabled="False" Height="30px" Width="170px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style17">Restaurant ID:</td>
            <td class="auto-style17">
                <asp:TextBox ID="txtrestroid" runat="server" Height="30px" Width="170px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style17">Name:</td>
            <td class="auto-style17">
                <asp:TextBox ID="txtname" runat="server" Height="30px" Width="170px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style17">
                <asp:Image ID="Image1" runat="server" Height="97px" Width="94px" />
            </td>
            <td class="auto-style17">
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <br />
                <asp:Button ID="btnupload" runat="server" BackColor="#003399" ForeColor="White" OnClick="btnupload_Click" Text="Upload" />
            </td>
        </tr>
        <tr>
            <td class="auto-style17" colspan="2">
                <asp:Button ID="btnaddnew" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btnaddnew_Click" Text="Add New" Width="100px" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnsave" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btnsave_Click" Text="Save" ToolTip="Save" Width="100px" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnupdate" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btnupdate_Click" Text="Update" Width="100px" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btndelete" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btndelete_Click" Text="Delete" Width="100px" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btncancel" runat="server" BackColor="#003399" ForeColor="White" Height="30px" OnClick="btncancel_Click" Text="Cancel" Width="100px" />
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="CatID" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="CatID" HeaderText="CatID" ReadOnly="True" SortExpression="CatID" />
                        <asp:BoundField DataField="RestroID" HeaderText="RestroID" SortExpression="RestroID" />
                        <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                        <asp:BoundField DataField="Image" HeaderText="Image" SortExpression="Image" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT * FROM [Category]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

