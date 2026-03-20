using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
public partial class Reports_Crystal_Datereport : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TheFoodBridge.Com\App_Data\TheFoodBridge.Com.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    DataSet ds = new DataSet();
    DataTable dt = new DataTable();
    ReportDocument crpt = new ReportDocument();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnsearch1_Click(object sender, EventArgs e)
    {

        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from[BillView] where Order_date between '" + tbdate1.Text + "' and  '" + tbdate2.Text + "'", cn);
        da.Fill(ds, "Order");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[Order]");
        crpt.Refresh();
        cn.Close();
    }

    protected void btnsearch5_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from billView where Category_Name ='" + DropDownList3.Text + "'", cn);
        da.Fill(ds, "billView");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[billView]");
        crpt.Refresh();
        cn.Close();
    }

    protected void btnserach3_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from billView where Menu_Name = '" + DropDownList2.Text + "'", cn);
        da.Fill(ds, "billView");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[billView]");
        crpt.Refresh();
        cn.Close();
    }

    protected void btnsearch2_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from Complaint where Complaint ='" + DropDownList4.Text + "'", cn);
        da.Fill(ds, "Order");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[Order]");
        crpt.Refresh();
        cn.Close();
    }

    protected void btnsearch4_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from[Menudetails]", cn);
        da.Fill(ds, "Menudetails");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[Menudetails]");
        crpt.Refresh();
        cn.Close();
    }

    protected void btnview_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from RestoRegistration Where Name ='" + DropDownList1.Text + "'", cn);
        da.Fill(ds, "RestoRegistration");
        da.Fill(ds);
        crpt.Load(Server.MapPath(@"~\Reports\Crystal\Datereport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "[RestoRegistration]");
        crpt.Refresh();
        cn.Close();
    }
}