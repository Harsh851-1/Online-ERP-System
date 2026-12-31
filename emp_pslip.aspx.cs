using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;

public partial class emp_pslip : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(
        "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    SqlDataAdapter ad = new SqlDataAdapter();
    SqlCommand cmd = new SqlCommand();
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
         
            if (Session["user_type"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }

            if (Session["user_type"].ToString() == "pu")
            {
                Response.Redirect("puhome.aspx");
            }
            else if (Session["user_type"].ToString() == "st")
            {
                Response.Redirect("sthome.aspx");
            }
            else if (Session["user_type"].ToString() == "sa")
            {
                Response.Redirect("sahome.aspx");
            }
            else if (Session["user_type"].ToString() == "ac")
            {
                Response.Redirect("achome.aspx");
            }

            fillgrid();
        }
    }

    protected void fillgrid()
    {
        dt = new DataTable();

        cmd.Connection = conn;
        cmd.CommandText = "SELECT * FROM emp_atte";

        ad = new SqlDataAdapter(cmd);
        ad.Fill(dt);

        empslip123.DataSource = dt;
        empslip123.DataBind();
    }

    protected void empslip123_SelectedIndexChanged(object sender, EventArgs e)
    {
    }

    protected void btngenerate_Click(object sender, EventArgs e)
    {
        if (empslip123.SelectedRow != null)
        {
            Session["salaryattid"] = empslip123.SelectedDataKey.Value.ToString();
            Response.Redirect("~/PaySlip.aspx");
        }
        else
        {
            Response.Write("<script>alert('Please select a row');</script>");
        }
    }
}