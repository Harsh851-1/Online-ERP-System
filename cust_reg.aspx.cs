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


public partial class cust_reg : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(
    "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            if (Session["user_type"].ToString() == "hr")
                Response.Redirect("hrhome.aspx");

            else if (Session["user_type"].ToString() == "pu")
                Response.Redirect("puhome.aspx");

            else if (Session["user_type"].ToString() == "st")
                Response.Redirect("sthome.aspx");

            else if (Session["user_type"].ToString() == "sa")
                Response.Redirect("sahome.aspx");

            else if (Session["user_type"].ToString() == "ac")
                Response.Redirect("achome.aspx");

            else if (Session["user_type"].ToString() == "")
                Response.Redirect("login.aspx");

            findid();
        }
    }

    protected void findid()
    {
        qry = "select MAX(cust_id) from cust_detail";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);
        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {
            if (sqldr.GetValue(0).ToString() == "")
                txtcust_id.Text = "1";
            else
                txtcust_id.Text = (Convert.ToInt32(sqldr.GetValue(0)) + 1).ToString();
        }

        sqldr.Close();
        conn.Close();
    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        txtcustname.Text = "";
        txtcustadd.Text = "";
        txtcustcontact.Text = "";
        error.Text = "";
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        qry = "insert into cust_detail(cust_id,cust_name,address,contact_no) values('"
        + txtcust_id.Text + "','"
        + txtcustname.Text + "','"
        + txtcustadd.Text + "','"
        + txtcustcontact.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.ExecuteNonQuery();

        conn.Close();

        findid();

        txtcustname.Text = "";
        txtcustadd.Text = "";
        txtcustcontact.Text = "";

        error.Text = "Successfully Registered!!!";
    }
}