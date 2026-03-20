using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ViewReport : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btncategory_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/ACategory.aspx");
    }

    protected void btnresto_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Restaurant.aspx");
    }

    protected void btnpayment_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Payment.aspx");
    }

    protected void btnorder_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Order1.aspx");
    }

    protected void btnmenureprt_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Menu.aspx");
    }

    protected void btnfeedback_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/feedback.aspx");
    }

    protected void btnenquiry_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Enquiry.aspx");
    }

    protected void btnuser_Click(object sender, EventArgs e)
    {
        Response.Redirect(@"~/Reports/Crystal/Userregistration.aspx");
    }
}