using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Customer_Order : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        string orderId = GridView1.SelectedDataKey.Value.ToString();

        cn.Open();
        cmd.Connection = cn;

        // Delete from OrderDetails table
        cmd.CommandText = "DELETE FROM OrderDetails WHERE OrID = @OrdID";
        cmd.Parameters.Clear();
        cmd.Parameters.AddWithValue("@OrdID", orderId);
        cmd.ExecuteNonQuery();

        // Delete from Payment table
        cmd.CommandText = "DELETE FROM Payment WHERE OrdID = @OrdID";
        cmd.ExecuteNonQuery();

        // Delete from Order table (enclosed with square brackets to avoid SQL reserved keyword issues)
        cmd.CommandText = "DELETE FROM [Order] WHERE OrdID = @OrdID";
        cmd.ExecuteNonQuery();

        cn.Close();
        GridView1.DataBind();

        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Order and related details deleted successfully.')</script>");
    }
}
