<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="RestoRegistration.aspx.cs" Inherits="User_RestoRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Overall form container styling */
        .form-container {
            width: 70%;
            margin: 40px auto;
            padding: 30px;
            background-color: #f7f7f7;
            border-radius: 8px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            font-family: Arial, sans-serif;
        }

        /* Title styling */
        .form-title {
            font-size: 28px;
            color: #003399;
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
        }

        /* Input field styling */
        .input-field {
            width: 100%;
            padding: 12px;
            border-radius: 5px;
            border: 1px solid #ddd;
            margin-bottom: 20px;
            font-size: 16px;
            box-sizing: border-box;
        }

        /* Input field focus effect */
        .input-field:focus {
            border-color: #003399;
            outline: none;
        }

        /* Button styling */
        .form-button {
            width: 200px;
            padding: 12px;
            background-color: #003399;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
            text-align: center;
            display: inline-block;
        }

        .form-button:hover {
            background-color: #0056b3;
        }

        /* File upload button styling */
        .upload-button {
            width: 150px;
            background-color: #00b3b3;
            color: white;
            border-radius: 5px;
            padding: 10px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .upload-button:hover {
            background-color: #009999;
        }

        /* File upload container */
        .file-upload-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-left: 20px;
        }

        /* Image container styling */
        .image-container {
            width: 160px;
            height: 100px;
            margin-bottom: 15px;
        }

        /* Row styling */
        .form-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            align-items: center;
        }

        .form-row label {
            font-size: 16px;
            color: #003399;
            width: 200px;
        }

        /* Column for input fields */
        .form-row .input-column {
            flex: 1;
        }

        /* Spacing between buttons */
        .button-container {
            text-align: center;
            margin-top: 30px;
        }

        .button-container button {
            margin: 0 20px;
        }
        .auto-style13 {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            width: 200px;
            padding: 12px;
            background-color: #003399;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            font-size: small;
            transition: background-color 0.3s ease;
            text-align: center;
            display: inline-block;
        }
        .auto-style14 {
            font-size: small;
        }
        .auto-style15 {
            width: 100%;
            padding: 12px;
            border-radius: 5px;
            border: 1px solid #ddd;
            margin-bottom: 20px;
            font-size: small;
            box-sizing: border-box;
        }
        .auto-style16 {
            width: 150px;
            background-color: #00b3b3;
            color: white;
            border-radius: 5px;
            padding: 10px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: small;
        }
        .auto-style17 {
            font-size: small;
            color: #003399;
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container">
        <div class="auto-style17">Restaurant Registration</div>
        <form>
            <div class="form-row">
                <label for="txtrestoid" class="auto-style14">Restaurant ID:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtrestoid" runat="server" Enabled="False" CssClass="auto-style15"></asp:TextBox>
                </div>
                <div class="file-upload-container">
                    <asp:Image ID="Image1" runat="server" Height="100px" Width="160px" CssClass="auto-style14" />
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="auto-style15" />
                    <asp:Button ID="btnupload" runat="server" CssClass="auto-style16" Text="Upload" OnClick="btnupload_Click" />
                </div>
            </div>

            <div class="form-row">
                <label for="txtrestoname" class="auto-style14">Restaurant Name:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtrestoname" runat="server" CssClass="auto-style15"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtaddress" class="auto-style14">Address:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" CssClass="auto-style15" Rows="3"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtemail" class="auto-style14">Email:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="auto-style15"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtcontactno" class="auto-style14">Contact No:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtcontactno" runat="server" TextMode="Phone" MaxLength="10" CssClass="auto-style15"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtcontactper" class="auto-style14">Contact Person:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtcontactper" runat="server" CssClass="auto-style15"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtusername" class="auto-style14">User Name:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtusername" runat="server" CssClass="auto-style15"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtpassword" class="auto-style14">Password:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtpassword" runat="server" CssClass="auto-style15" TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <label for="txtconfirm" class="auto-style14">Confirm Password:</label>
                <div class="input-column">
                    <asp:TextBox ID="txtconfirm" runat="server" CssClass="auto-style15" TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <div class="button-container">
                <asp:Button ID="btnsubmit" runat="server" CssClass="auto-style13" Text="Submit" OnClick="btnsubmit_Click" />
                <span class="auto-style14">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="btncancel" runat="server" CssClass="auto-style13" Text="Cancel" OnClick="btncancel_Click" />
            </div>
        </form>
    </div>
</asp:Content>
