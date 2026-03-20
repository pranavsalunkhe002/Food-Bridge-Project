using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class User_UserRegistration : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click1(object sender, EventArgs e)
    {
        if (rdmale.Checked == false && rdfemale.Checked == false)
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "Submit", "<Script language = 'Javascript'> alert('Please Choose Gender...')</Script>");
        }
        else
        {
            cn.Open();
            cmd.CommandText = "insert into UserRegistration values (" + txtuserid.Text + ",'" + txtname.Text + "'," + txtmobileno.Text + ",'" + txtemail.Text + "','" + drpcity.Text + "',@g,'" + txtusername.Text + "','" + txtpassword.Text + "')";
            if (rdmale.Checked == true)
                cmd.Parameters.Add("@g", rdmale.Text);
            else
                cmd.Parameters.Add("@g", rdfemale.Text);
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();
            ClientScript.RegisterStartupScript(Page.GetType(), "Submit", "<Script language = 'Javascript'> alert('form Submited Successfully...!!!')</Script>");
        }
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        txtuserid.Text = " ";
        txtname.Text = " ";
        txtmobileno.Text = " ";
        txtemail.Text = " ";
        txtusername.Text = " ";
        txtpassword.Text = " ";
        txtconfermpassword.Text = " ";
    }
}