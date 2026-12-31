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

public partial class sales_entry : System.Web.UI.Page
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

        ddlitm_name.Enabled = false;

        qry = "select item_id from sales_order where so_no='" + ddlord_no.SelectedValue + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {
            ddlitm_name.SelectedValue = sqldr.GetValue(0).ToString();
        }

        sqldr.Close();

        conn.Close();

    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into sales_entry(sales_bill_no,sales_date,so_no,item_id,sales_qty,sales_amount) values('"
        + txtbill_no.Text + "','"
        + txtso_date.Text + "','"
        + ddlord_no.SelectedValue + "','"
        + ddlitm_name.SelectedValue + "','"
        + txtqty.Text + "','"
        + txtamount.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        allClear();

        lblmsg.Text = "Record saved";

    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        allClear();
    }


    protected void findid()
    {

        qry = "select MAX(sales_bill_no) from sales_entry";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {

            if (sqldr.GetValue(0).ToString() == "")
            {
                txtbill_no.Text = "1";
            }

            else
            {
                txtbill_no.Text = Convert.ToString(Convert.ToInt32(sqldr.GetValue(0).ToString()) + 1);
            }

        }

        sqldr.Close();

        conn.Close();

    }


    protected void allClear()
    {

        txtamount.Text = "";
        txtbill_no.Text = "";
        txtqty.Text = "";
        txtso_date.Text = "";

        lblmsg.Text = "";

        findid();

    }


    protected void ddlord_no_SelectedIndexChanged(object sender, EventArgs e)
    {

        qry = "select item_id from sales_order where so_no='" + ddlord_no.SelectedValue + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {
            ddlitm_name.SelectedValue = sqldr.GetValue(0).ToString();
        }

        sqldr.Close();

        conn.Close();

    }

}