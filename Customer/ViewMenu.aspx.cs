using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Customer_Default : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void DataList2_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        Button btn = sender as Button;
        string s = btn.CommandArgument;
       
        Session["catname"] = s.ToString();
       // Response.Redirect(@"~\Customer\ViewMenu.aspx");
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        //ImageButton btn = sender as ImageButton;
        //int a = Convert.ToInt32(btn.CommandArgument);
        //Session["menuname"] = a;
        string a = Session["rname"].ToString();
        Button btn1 = sender as Button;
        int n =Convert.ToInt32 (btn1.CommandArgument);

        string b = Session["catname"].ToString();

        string unm = Session["cuser"].ToString();



        cn.Open();
        cmd.CommandText = "select price from Menudetails where menuid=" + n+"";
        cmd.Connection = cn;
        int price = Convert.ToInt32(cmd.ExecuteScalar());
        cn.Close();

        cn.Open();
        cmd.CommandText = "insert into Cart values('" + a + "','"+ b +"',"+ n +",'"+unm+"',"+price+")";
        cmd.ExecuteNonQuery();

        ClientScript.RegisterStartupScript(Page.GetType(), "Submit", "<Script language ='javascript'>alert('Successfully !!')</Script>");
        cn.Close();
    }
}