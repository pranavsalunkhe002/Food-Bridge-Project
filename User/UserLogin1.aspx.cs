 using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class User_UserLogin1 : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataTable dt = new DataTable();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnlogin_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select * from UserRegistration where username='" + txtusername.Text + "' and Password='" + txtpassword.Text + "' ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        da.SelectCommand = cmd;
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            Session["cuser"] = txtusername.Text;
            Response.Redirect(@"~/Customer/Home.aspx");
            ClientScript.RegisterStartupScript(Page.GetType(), "update", "<script language='javascript'>alert('Login successful...!')</script>");
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "update", "<script language='javascript'>alert('Login failed...!')</script>");
        }
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }
    protected void clear()
    {
        txtusername.Text = "";
        txtpassword.Text = "";
    }

}