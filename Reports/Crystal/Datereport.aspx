<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Datereport.aspx.cs" Inherits="Reports_Crystal_Datereport" %>

<%@ Register namespace="CrystalDecisions.Web" tagprefix="Web" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style1">
        <tr>
            <td class="auto-style3">Search Order By Date:</td>
            <td>Search Order Category:</td>
        </tr>
        <tr>
            <td class="auto-style3">From Date:<asp:TextBox ID="tbdate1" runat="server" style="height: 29px; width: 188px" TextMode="Date"></asp:TextBox>
            </td>
            <td>Select Category:<asp:DropDownList ID="DropDownList3" runat="server" DataSourceID="SqlDataSource3" DataTextField="Category_Name" DataValueField="Category_Name">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:DatabaseConnectionString1 %>" SelectCommand="SELECT DISTINCT [Category_Name] FROM [Category]"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style3">To Date:&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="tbdate2" runat="server" TextMode="Date"></asp:TextBox>
            </td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnsearch2" runat="server" BackColor="#003366" ForeColor="White" OnClick="btnsearch2_Click" Text="Search" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnsearch1" runat="server" BackColor="#003366" ForeColor="White" OnClick="btnsearch1_Click" Text="Search" />
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;Search Order&nbsp; By Restaurant</td>
            <td>Search Complaint:</td>
        </tr>
        <tr>
            <td class="auto-style3">Select Restaurant:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="Name" DataValueField="Name">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DatabaseConnectionString1 %>" SelectCommand="SELECT DISTINCT [Name] FROM [Restaurants]"></asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnsearch5" runat="server" BackColor="#006699" ForeColor="White" OnClick="btnsearch5_Click" Text="Search" />
            </td>
            <td>Select Complaint:<asp:DropDownList ID="DropDownList4" runat="server" DataSourceID="SqlDataSource4" DataTextField="Complaint" DataValueField="Complaint">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:DatabaseConnectionString1 %>" SelectCommand="SELECT DISTINCT [Complaint], [restoname], [Mobile], [Address], [Name] FROM [Complaint]"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Search Order By Menu&nbsp;</td>
            <td>
                <asp:Button ID="btnsearch4" runat="server" BackColor="#003366" ForeColor="White" OnClick="btnsearch4_Click" Text="Search" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Select Menu:<asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource2" DataTextField="Menu_Name" DataValueField="Menu_Name">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:DatabaseConnectionString1 %>" SelectCommand="SELECT [Menu_Name] FROM [Menu]"></asp:SqlDataSource>
            </td>
            <td>Most Selling Menus:</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnserach3" runat="server" BackColor="#003366" ForeColor="White" OnClick="btnserach3_Click" Text="Search" />
            </td>
            <td>
                <asp:Button ID="btnview" runat="server" BackColor="#003366" ForeColor="White" OnClick="btnview_Click" Text="View" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3">
                <Web:CrystalReportSource ID="CrystalReportSource1" runat="server" Visible="True">
                    <report filename="Report\bill.rpt">
                    </report>
                </Web:CrystalReportSource>
            </td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

