using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Admin_ManageProduct : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnadd_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(SpeciID) from ProductSpecification";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtspecificationid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(SpeciID) from ProductSpecification";
            cmd.Connection = cn;
            int N = Convert.ToInt32(cmd.ExecuteScalar());
            N++;
            txtspecificationid.Text = N.ToString();
            cn.Close();

        }
        cn.Open();
        cmd.CommandText = "insert into ProductSpecification values(" + txtspecificationid.Text + "," + txtproductid.Text + ",'" + txtspecificationname.Text + "' ,'" + txtspecificationvalues.Text + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView2.DataBind();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<Script language = 'Javascript' > alert('Specifiaction Data Saved Successfully....!')</Script>");

    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into ManageProduct values(" + txtproductid.Text + ",'" + txtproductname.Text + "','"+drpproductcategory.Text+"'," + txtproductprice.Text + "," + txtproductstock.Text + ",'" + Image1.ImageUrl + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        Clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Category Added...')</script>");
    }

    protected void update_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "update ManageProduct set ProdName ='" + txtproductname.Text + "', ProdCategory = '" + drpproductcategory.Text + "', ProdPrice ="
            + txtproductprice.Text + ",ProdStock = " + txtproductstock.Text + ", ProdImage ='" + Image1.ImageUrl + "' where ProdId =" + txtproductid.Text + " ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView2.DataBind();
        ClientScript.RegisterStartupScript(Page.GetType(), "update", "<Script language = 'Javascript' > alert('Data Updated Successfully....!')</Script>");
    }

    protected void btndelete_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "delete from ManageProduct where ProdID=" + txtproductid.Text + "";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView2.DataBind();
        Clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Category Deleted...')</script>");
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        Clear();
    }
    protected void Clear()
    {
        txtproductid.Text = " ";
        txtproductname.Text = " ";
        txtproductprice.Text = " ";
        txtproductstock.Text = " ";
        txtspecificationid.Text = " ";
        txtspecificationname.Text = " ";
        txtspecificationvalues.Text = " ";
        Image1.ImageUrl = " ";
    }

    protected void btnaddnew_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(ProdID) from ManageProduct";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtproductid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(ProdID) from ManageProduct";
            cmd.Connection = cn;
            int N = Convert.ToInt32(cmd.ExecuteScalar());
            N++;
            txtproductid.Text = N.ToString();
            cn.Close();

        }
        Panel1.Visible = true;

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
            ClientScript.RegisterStartupScript(Page.GetType(), "Error", "<Script language = 'Javascript' > alert('Please Select Image')</Script>");
        }
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
       txtspecificationid.Text = GridView1.SelectedRow.Cells[1].Text;
       txtspecificationname.Text = GridView1.SelectedRow.Cells[2].Text;
       txtspecificationvalues.Text = GridView1.SelectedRow.Cells[3].Text;
    }

    protected void GridView2_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtproductid.Text = GridView2.SelectedRow.Cells[1].Text;
        txtproductname.Text = GridView2.SelectedRow.Cells[3].Text;
        txtproductprice.Text = GridView2.SelectedRow.Cells[4].Text;
        txtproductstock.Text = GridView2.SelectedRow.Cells[5].Text;
        Image1.ImageUrl = GridView2.SelectedRow.Cells[6].Text;
    }
}