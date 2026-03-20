using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class User_Enquiry1 : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {

        cn.Open();
        cmd.CommandText = "insert into Enquiry values('" + txtname.Text + "','" + txtemail.Text + "','" + txtsubject.Text + "','" + txtmessage.Text + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Enquiry Submitted.....!!!')</script>");
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }
    protected void clear()
    {
        txtname.Text = "";
        txtemail.Text = "";
        txtsubject.Text = "";
        txtmessage.Text = "";
        
    }
}
