using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Admin_ManageCustomer : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        //String orderId = GridView1.SelectedDataKey.Value.ToString();

        //cn.Open();
        //cmd.Connection = cn;

        // Delete from OrderDetails table
        //cmd.CommandText = "DELETE FROM UserRegistration WHERE UserID = @UserID";
        //cmd.Parameters.Clear();
        //cmd.Parameters.AddWithValue("@UserID",);
        //cmd.ExecuteNonQuery();
    }
}