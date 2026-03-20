using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Resturant_AddMenuDatails : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        txtrestoname.Text = Session["rname"].ToString();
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

    protected void btnaddnew_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(menuid)from Menudetails";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtmenuid.Text = n.ToString();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(menuid)from Menudetails";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtmenuid.Text = y.ToString();
        }
        cn.Close();
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {

        cn.Open();
        cmd.CommandText = "insert into Menudetails values(" + txtmenuid.Text + ",'" + drpcattype.Text+"','" + drpcatname.Text + "','" + txtrestoname.Text + "','" + txtmenuname.Text + "','" + txtprice.Text + "','" + txtdesciption.Text + "','" + Image1.ImageUrl + "')";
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
        cmd.CommandText = "update Menudetails set  cattype='" + drpcattype.Text + "',catname='" + drpcatname.Text + "',restoname='" + txtrestoname.Text + "',manuname='" + txtmenuname.Text + "',price='" + txtprice.Text + "',description='" + txtdesciption.Text + "',image='" + Image1.ImageUrl + "'where menuid=" + txtmenuid.Text + " ";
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
        cmd.CommandText = "delete from Menudetails where catid=" + txtmenuid.Text + "";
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
        txtmenuid.Text = "";
        txtmenuname.Text = "";
        txtprice.Text = "";
        txtdesciption.Text = "";
        Image1.ImageUrl = "";
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtmenuid.Text = GridView1.SelectedRow.Cells[1].Text;
        drpcattype.Text= GridView1.SelectedRow.Cells[2].Text;
        drpcatname.Text = GridView1.SelectedRow.Cells[3].Text;
        txtrestoname.Text = GridView1.SelectedRow.Cells[4].Text;
        txtmenuname.Text = GridView1.SelectedRow.Cells[5].Text;
        txtprice.Text = GridView1.SelectedRow.Cells[6].Text;
        txtdesciption.Text = GridView1.SelectedRow.Cells[7].Text;
        Image1.ImageUrl = GridView1.SelectedRow.Cells[8].Text;
    }



   
}
