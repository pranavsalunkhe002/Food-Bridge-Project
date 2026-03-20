using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Admin_ProcessOrder : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }



    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        lbloid.Text = GridView1.SelectedRow.Cells[1].Text;
        lblcustname.Text = GridView1.SelectedRow.Cells[2].Text;
        lbladdress.Text = GridView1.SelectedRow.Cells[3].Text;
        lblcity.Text = GridView1.SelectedRow.Cells[4].Text;
        lblpin.Text = GridView1.SelectedRow.Cells[5].Text;
        lblodrcontact.Text = GridView1.SelectedRow.Cells[6].Text;
        lblorddate.Text = GridView1.SelectedRow.Cells[7].Text;
        DropDownList1.Text = GridView1.SelectedRow.Cells[8].Text;
        lblammount.Text = GridView1.SelectedRow.Cells[9].Text;

    }

    protected void btnupdate_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "update [Order] set OrdStatus='" + DropDownList1.Text + "'where OrdID=" + lbloid.Text+" ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        
        ClientScript.RegisterStartupScript(Page.GetType(), "update", "<script language='javascript'>alert('Status Updated..!!!')</script>");
    }



    protected void btnupload_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "update [Order] set OrdStatus='" + DropDownList1.Text + "'where OrdID=" + lbloid.Text + " ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();

        ClientScript.RegisterStartupScript(Page.GetType(), "update", "<script language='javascript'>alert('Status Updated..!!!')</script>");
    }


}