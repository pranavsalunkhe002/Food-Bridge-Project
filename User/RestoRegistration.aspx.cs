using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class User_RestoRegistration : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnupload_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile == true)
        {
            FileUpload1.SaveAs(Server.MapPath("~/Images/" + FileUpload1.FileName));
            Image1.ImageUrl = "~/Images/" + FileUpload1.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "upload", "<script language='javascript'>alert('please select image')</script>");
        }
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {

        cn.Open();
        cmd.CommandText = "select count(RestoId)from RestoRegistration";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtrestoid.Text = n.ToString();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(RestoId)from RestoRegistration";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtrestoid.Text = y.ToString();
        }
        cn.Close();
        cn.Open();
            cmd.CommandText = "insert into RestoRegistration values (" + txtrestoid.Text + ",'" + txtrestoname.Text + "','" + txtaddress.Text + "','" + txtemail.Text + "'," + txtcontactno.Text + ",'"+txtcontactper.Text+"','" +txtusername.Text + "','" + txtpassword.Text + "','"+ Image1.ImageUrl+"')";
            
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();
            ClientScript.RegisterStartupScript(Page.GetType(), "Submit", "<Script language = 'Javascript'> alert('form Submited Successfully...!!!')</Script>");
        
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }
    protected void clear()
    {
        txtrestoid.Text = "";
        txtrestoname.Text = "";
        txtaddress.Text = "";
        txtemail.Text = "";
        txtcontactno.Text = "";
        txtcontactper.Text = "";
        txtusername.Text = "";
        txtpassword.Text = "";
        Image1.ImageUrl = "";
    }
}