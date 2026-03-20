<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="User_Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div id="wowslider-container1">
        <div class="ws_images">
            <ul>
                <li>
                    <img id="wows1_0" alt="" src="../data1/images/premium_photo1682130100826913b21060e4e.jpg" title="" /></li>
                <li>
                    <img id="wows1_1" alt="" src="../data1/images/img_20241020_155503.jpg" title="" /></li>
                <li>
                    <img id="wows1_2" alt="" src="../data1/images/premium_photo16706014401463b33dfcd7e17.jpg" title="" /></li>
                <li>
                    <img id="wows1_3" alt="" src="../data1/images/photo1598511726903ef08ef6eff94.jpg" title="" /></li>
                <li><a href="../http://wowslider.com/vi">
                    <img id="wows1_4" alt="cssslider" src="../data1/images/premium_photo16741063478668282d8c19f84.jpg" title="0" /></a></li>
                <li>
                    <img id="wows1_5" alt="" src="../data1/images/img_20241020_155358.jpg" title="" /></li>
            </ul>
        </div>
        <div class="ws_bullets">
            <div>
                <a href="../#" title=""><span>
                <img alt="" src="../data1/tooltips/premium_photo1682130100826913b21060e4e.jpg" />1</span></a> <a href="../#" title=""><span>
                <img alt="" src="../data1/tooltips/img_20241020_155503.jpg" />2</span></a> <a href="../#" title=""><span>
                <img alt="" src="../data1/tooltips/premium_photo16706014401463b33dfcd7e17.jpg" />3</span></a> <a href="../#" title=""><span>
                <img alt="" src="../data1/tooltips/photo1598511726903ef08ef6eff94.jpg" />4</span></a> <a href="../#" title="0"><span>
                <img alt="0" src="../data1/tooltips/premium_photo16741063478668282d8c19f84.jpg" />5</span></a> <a href="../#" title=""><span>
                <img alt="" src="../data1/tooltips/img_20241020_155358.jpg" />6</span></a>
            </div>
        </div>
        <div class="ws_script" style="position:absolute;left:-99%">
            <a href="../http://wowslider.com">responsive slider</a> by WOWSlider.com v8.7</div>
        <div class="ws_shadow">
        </div>
    </div>
	<script type="text/javascript" src="../engine1/wowslider.js"></script>
	<script type="text/javascript" src="../engine1/script.js"></script>
</asp:Content>

