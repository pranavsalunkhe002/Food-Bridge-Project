using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Customer_Cart : System.Web.UI.Page

{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    //SqlCommand cmd = new SqlCommand();
    SqlDataReader dr;
    SqlDataAdapter da = new SqlDataAdapter();
    DataSet ds = new DataSet();
    DataTable dt = new DataTable();
    SqlCommand cmd = new SqlCommand();
    int a, c, d, f, amt;
    String b;
    string st, st1 = "-", status = "Inprocess";
    int pid;

    protected void Page_Load(object sender, EventArgs e)
    {
        txtcustname.Text = Session["cuser"].ToString();
        txtorderdate.Text = System.DateTime.Now.ToShortDateString();
        cn.Open();
        cmd.CommandText = "Select count(OrdID) from [Order]";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtorderid.Text = n.ToString();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(OrdID) from [Order]";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtorderid.Text = y.ToString();
        }
        

        
    }



    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
       
    }



    protected void Button2_Click(object sender, EventArgs e)
    {
        
        //  Panel.visible = true;

    }



    protected void Button3_Click(object sender, EventArgs e)
    {
        for (int i = 0; i < GridView1.Rows.Count; i++)
        {
            string restoname = (GridView1.Rows[i].Cells[0].Text);
            string catname = GridView1.Rows[i].Cells[1].Text;
            string mid = (GridView1.Rows[i].Cells[2].Text);
            string uname = (GridView1.Rows[i].Cells[3].Text);
            int price = Convert.ToInt32(GridView1.Rows[i].Cells[4].Text);
            DropDownList q = (DropDownList)GridView1.Rows[i].FindControl("DropDownList1") as DropDownList;
            //DropDownList q = sender as DropDownList;
            //GridViewRow row = (GridViewRow)q.NamingContainer;
            c = Convert.ToInt32(q.SelectedItem.Text);
            Label lbltotal = (Label)GridView1.Rows[i].FindControl("lbltotal") as Label;
            cn.Close();
            cn.Open();
            cmd.CommandText = "insert into OrderDetails values(" + txtorderid.Text + "," + mid + ",'" + txtcustname.Text + "'," + price + "," + q.Text + "," + lbltotal.Text + ",'"+restoname+"')";
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();
            
        }

        cmd.Parameters.Clear();
        cn.Open();
        cmd.CommandText = "insert into [Order] values(" + txtorderid.Text + ",'" + txtcustname.Text + "','" + txtdeladd.Text + "','" + txtdelcity.Text + "'," + txtdelpin.Text + "," + txtdelcontact.Text + ",'" + txtorderdate.Text + "','" + status + "'," + lblgrandtotal.Text + ",'"+DropDownList2.Text +"')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        

        cn.Open();
        cmd.CommandText = "delete  from CartDetails where username='" + txtcustname.Text + "'and restoname='"+DropDownList2.Text +"' ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        cn.Open();
        cmd.CommandText = "delete  from Cart where username='" + txtcustname.Text + "' and restoname='"+ DropDownList2 + "' ";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        Session["ordid"] = txtorderid.Text;
        Session["totamount"] = lblgrandtotal.Text;
        Response.Redirect(@"~\Customer\Payment.aspx");
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        for (int i = 0; i < GridView1.Rows.Count; i++)
        {
            string restoname = (GridView1.Rows[i].Cells[0].Text);
            string catname = GridView1.Rows[i].Cells[1].Text;
            string mid = (GridView1.Rows[i].Cells[2].Text);
            string uname = (GridView1.Rows[i].Cells[3].Text);
            int price = Convert.ToInt32(GridView1.Rows[i].Cells[4].Text);
            DropDownList q = (DropDownList)GridView1.Rows[i].FindControl("DropDownList1") as DropDownList;
            //DropDownList q = sender as DropDownList;
            //GridViewRow row = (GridViewRow)q.NamingContainer;
            c = Convert.ToInt32(q.SelectedItem.Text);
            Label lbltotal = (Label)GridView1.Rows[i].FindControl("lbltotal") as Label;

            cn.Close();
            cn.Open();
            cmd.CommandText = "select manuname from Menudetails where menuid=" + mid + "";
            cmd.Connection = cn;
            string mname = cmd.ExecuteScalar().ToString();
            cn.Close();
            
            cn.Open();
            cmd.CommandText = "insert into CartDetails values('"+ uname + "','" + restoname + "','" + catname + "'," + mid + ",'" + mname + "'," + price + "," + q.Text + ","+ lbltotal.Text+ ")";
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();


        }


        // display total amount
        cn.Open();
        cmd.CommandText = "Select sum (total) from CartDetails where username='" + txtcustname.Text + "' and restoname='"+DropDownList2.Text+"'";
        int amt = Convert.ToInt32(cmd.ExecuteScalar());
        cmd.Connection = cn;
        lblgrandtotal.Text = amt.ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "Select count(PayID) from [Payment]";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            pid = n;
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select MAX(PayID) from [Payment]";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            pid = y;
        }
    }
   
       


    







    

    protected void DropDownList1_SelectedIndexChanged1(object sender, EventArgs e)
    {
        DropDownList q = sender as DropDownList;
        GridViewRow row = (GridViewRow)q.NamingContainer;
        int price = Convert.ToInt32(row.Cells[4].Text);
        Label lbltotal = row.FindControl("lbltotal") as Label;

        string s = Convert.ToString(price * Convert.ToInt32(q.SelectedItem.Text));
        lbltotal.Text = s;
    }
}