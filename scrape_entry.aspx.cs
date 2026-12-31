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

public partial class scrape_entry : System.Web.UI.Page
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


    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into scrape_entry(scrape_no,scrape_date,item_id,scrape_qty) values('"
        + txtscrape_no.Text + "','"
        + txtscrape_date.Text + "','"
        + ddlitm_name.SelectedValue + "','"
        + txtscrapeqty.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        allclear();

        lblmsg.Text = "Record saved";

        findid();

    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        allclear();
    }


    protected void allclear()
    {
        txtscrape_date.Text = "";
        txtscrapeqty.Text = "";
    }


    protected void findid()
    {

        qry = "select MAX(scrape_no) from scrape_entry";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {

            if (sqldr.GetValue(0).ToString() == "")
            {
                txtscrape_no.Text = "1";
            }

            else
            {
                txtscrape_no.Text = Convert.ToString(Convert.ToInt32(sqldr.GetValue(0).ToString()) + 1);
            }

        }

        sqldr.Close();

        conn.Close();

    }


    protected void ddlitm_name_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

}

