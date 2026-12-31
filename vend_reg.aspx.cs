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

public partial class vend_reg : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            if (Session["user_type"].ToString() == "hr")
            {
                Response.Redirect("hrhome.aspx");
            }

            else if (Session["user_type"].ToString() == "pu")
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

            else if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

            findid();

        }

    }

    protected void findid()
    {

        qry = "select MAX(vend_id) from vend_detail";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {

            if (sqldr.GetValue(0).ToString() == "")
            {
                txtvend_id.Text = "1";
            }
            else
            {
                txtvend_id.Text = Convert.ToString(Convert.ToInt32(sqldr.GetValue(0).ToString()) + 1);
            }

        }

        sqldr.Close();
        conn.Close();

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into vend_detail(vend_id,vend_name,address,contact_no) values('"
        + txtvend_id.Text + "','"
        + txtvendname.Text + "','"
        + txtvendadd.Text + "','"
        + txtvendcontact.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        findid();

        txtvendname.Text = "";
        txtvendadd.Text = "";
        txtvendcontact.Text = "";

        error.Text = "Successfully Registered!!!";

    }

    protected void btnReset_Click(object sender, EventArgs e)
    {

        txtvendname.Text = "";
        txtvendadd.Text = "";
        txtvendcontact.Text = "";

        error.Text = "";

    }

}