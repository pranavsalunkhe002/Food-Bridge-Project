using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Resturant_AddCategory : System.Web.UI.Page
{

    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        txtrestoname.Text = Session["rname"].ToString();
    }

    

    protected void btnaddnew_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(catid)from Addcategory";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtcatid.Text = n.ToString();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(catid)from Addcategory";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtcatid.Text = y.ToString();
        }
        cn.Close();
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into Addcategory values(" + txtcatid.Text + ",'" + txtrestoname.Text + "','" + drpmenutype.Text + "','"+txtcatname.Text+"')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        Clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Category Added...')</script>");
    }

    protected void btnupdate_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "update Addcategory set restoname='" + txtrestoname.Text + "',type='" + drpmenutype.Text + "',catname='" + txtcatname.Text+"'where catid=" + txtcatid.Text + " ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        Clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "update", "<script language='javascript'>alert('category Updated..!!!')</script>");
    }


    protected void btndelete_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "delete from Addcategory where catid=" + txtcatid.Text + "";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        Clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Category Deleted...')</script>");
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        Clear();
    }
    protected void Clear()
    {
        txtcatid.Text = "";
        txtrestoname.Text = "";
        drpmenutype.Text = "";
        txtcatname.Text = "";
        
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtcatid.Text = GridView1.SelectedRow.Cells[1].Text;
        txtrestoname.Text = GridView1.SelectedRow.Cells[2].Text;
        drpmenutype.Text = GridView1.SelectedRow.Cells[3].Text;
        txtcatname.Text = GridView1.SelectedRow.Cells[4].Text;
        
    }
}

