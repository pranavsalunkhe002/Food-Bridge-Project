using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;

public partial class Reports_Crystal_Bill : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    DataSet ds = new DataSet();
    ReportDocument crpt = new ReportDocument();

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            cn.Open();

            // Fetch data from tables
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM [Order]", cn);
            SqlDataAdapter db = new SqlDataAdapter("SELECT * FROM Payment", cn);
            SqlDataAdapter dc = new SqlDataAdapter("SELECT * FROM UserRegistration", cn);

            // Fill dataset with respective table names
            da.Fill(ds, "Order");
            db.Fill(ds, "Payment");
            dc.Fill(ds, "UserRegistration");

            // Load Crystal Report
            crpt.Load(Server.MapPath(@"~\Reports\Crystal\Bill.rpt"));
            crpt.SetDataSource(ds);
            CrystalReportViewer1.ReportSource = crpt;

            // Export report as PDF
            crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "Payment");
            crpt.Refresh();
        }
        catch (Exception ex)
        {
            Response.Write("Error: " + ex.Message);
        }
        finally
        {
            // Ensure connection is closed properly
            if (cn.State == ConnectionState.Open)
                cn.Close();
        }
    }
}
