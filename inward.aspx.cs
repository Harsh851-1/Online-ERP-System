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

public partial class inward : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    SqlDataAdapter ad;
    SqlCommand cmd;
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            if (Session["user_type"].ToString() == "hr")
            {
                Response.Redirect("hrhome.aspx");
            }

            else if (Session["user_type"].ToString() == "sa")
            {
                Response.Redirect("sahome.aspx");
            }

            else if (Session["user_type"].ToString() == "ac")
            {
                Response.Redirect("achome.aspx");
            }

            else if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

            fillgrid();

        }

    }

    protected void fillgrid()
    {

        dt = new DataTable();

        cmd = new SqlCommand("SELECT * FROM viewPurchaseEntry", conn);

        ad = new SqlDataAdapter(cmd);

        ad.Fill(dt);

        inward123.DataSource = dt;

        inward123.DataBind();

    }

    protected void inward123_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {

        string str = "SELECT * FROM viewPurchaseEntry WHERE bill_no LIKE '" + txtsearch.Text + "%'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        inward123.DataSource = dr;

        inward123.DataBind();

        conn.Close();

    }

}