using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Customer_Payment : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        txtcustname.Text = Session["cuser"].ToString();
        txtordid.Text = Session["ordid"].ToString();
        lbltotamount.Text = Session["totamount"].ToString();
        txtpaydate.Text = System.DateTime.Now.ToShortDateString();

        cn.Open();
        cmd.CommandText = "Select count(PayID) from [Payment]";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtpayid.Text = n.ToString();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(OrdID) from [Payment]";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtpayid.Text = y.ToString();
        }
        Panel2.Visible = false;
        Panel4.Visible = false;
    }

    protected void btnpaynow_Click(object sender, EventArgs e)
    {
        cn.Close();
        cn.Open();
        cmd.CommandText = "insert into [Payment]values (" + txtpayid.Text + "," + txtordid.Text + ",'" + txtpaydate.Text + "',@p31," + lbltotamount.Text + ",'" + drpbank.Text + "'," + txtcardno.Text + "," + txtcvv.Text + ",'" + txtexp.Text + "')";
        cmd.Connection = cn;


        if (rdcod.Checked)
        {
            cmd.Parameters.AddWithValue("@p31", rdcod.Text);
        }
        else if (rdpayonline.Checked)
        {
            cmd.Parameters.AddWithValue("@p31", rdpayonline.Text);
        }
        else if (rdupi.Checked)
        {
            cmd.Parameters.AddWithValue("@p31", rdupi.Text);
        }

        cmd.ExecuteNonQuery();
        cn.Close();
    }

    protected void rdpayonline_CheckedChanged(object sender, EventArgs e)
    {
        if (rdpayonline.Checked == true)
        {
            Panel4.Visible = true;
            Panel2.Visible = false;
            Image1.Visible = true;


        }
    }

    protected void rdcod_CheckedChanged(object sender, EventArgs e)
    {

        Panel2.Visible = false;
        Panel4.Visible = false;
    }

    protected void rdupi_CheckedChanged(object sender, EventArgs e)
    {
        if (rdupi.Checked == true)
        {
            Panel2.Visible = true;
            Panel4.Visible = false;
        }
    }



    protected void btnbill_Click(object sender, EventArgs e)
    {

    }
}