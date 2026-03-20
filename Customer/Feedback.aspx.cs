using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Customer_Feedback : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton1.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton2.ImageUrl = "~/Images/Star.gif";
        ImageButton3.ImageUrl = "~/Images/Star.gif";
        ImageButton4.ImageUrl = "~/Images/Star.gif";
        ImageButton5.ImageUrl = "~/Images/Star.gif";

    }

    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton1.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton2.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Images/Star.gif";
        ImageButton4.ImageUrl = "~/Images/Star.gif";
        ImageButton5.ImageUrl = "~/Images/Star.gif";
    }

    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton1.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton2.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Images/Star.gif";
        ImageButton5.ImageUrl = "~/Images/Star.gif";
    }

    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton1.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton2.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton5.ImageUrl = "~/Images/Star.gif";
    }

    protected void ImageButton5_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton1.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton2.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Images/FilledStar.gif";
        ImageButton5.ImageUrl = "~/Images/FilledStar.gif";
    }
}