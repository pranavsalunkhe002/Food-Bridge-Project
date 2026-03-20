<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ViewReport.aspx.cs" Inherits="Admin_ViewReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .report-container {
            text-align: center;
            padding: 30px;
        }

        .report-button {
            width: 200px;
            padding: 12px;
            margin: 10px;
            font-size: 16px;
            font-weight: bold;
            color: white;
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s ease-in-out;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
        }

        .report-button:hover {
            transform: scale(1.1);
            background: linear-gradient(45deg, #2575fc, #6a11cb);
            box-shadow: 0px 6px 12px rgba(0, 0, 0, 0.3);
        }

        @media (max-width: 600px) {
            .report-button {
                width: 90%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="report-container">
        <asp:Button ID="btncategory" runat="server" CssClass="report-button" OnClick="btncategory_Click" Text="Category Report" />
        <asp:Button ID="btnenquiry" runat="server" CssClass="report-button" OnClick="btnenquiry_Click" Text="Enquiry Report" />
        <br />
        <asp:Button ID="btnfeedback" runat="server" CssClass="report-button" OnClick="btnfeedback_Click" Text="Feedback Report" />
        <asp:Button ID="btnmenureprt" runat="server" CssClass="report-button" OnClick="btnmenureprt_Click" Text="Menu Report" />
        <br />
        <asp:Button ID="btnorder" runat="server" CssClass="report-button" OnClick="btnorder_Click" Text="Order Report" />
        <asp:Button ID="btnpayment" runat="server" CssClass="report-button" OnClick="btnpayment_Click" Text="Payment Report" />
        <br />
        <asp:Button ID="btnresto" runat="server" CssClass="report-button" OnClick="btnresto_Click" Text="Restaurant Report" />
        <asp:Button ID="btnuser" runat="server" CssClass="report-button" OnClick="btnuser_Click" Text="User Report" />
    </div>
</asp:Content>
