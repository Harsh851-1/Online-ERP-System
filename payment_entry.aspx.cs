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

public partial class payment_entry : System.Web.UI.Page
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
            else if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

            findid();
        }
    }

    protected void findid()
    {
        qry = "select MAX(pay_id) from payment_entry";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {
            if (sqldr.GetValue(0).ToString() == "")
            {
                txtpay_id.Text = "1";
            }
            else
            {
                txtpay_id.Text = Convert.ToString(Convert.ToInt32(sqldr.GetValue(0).ToString()) + 1);
            }
        }

        sqldr.Close();
        conn.Close();
    }

    protected void ibsubmit_Click(object sender, EventArgs e)
    {
        qry = "insert into payment_entry(pay_id,pay_date,vend_id,bill_no,pay_amount,pay_mode,bank_name,cheque_dd_no) values('"
            + txtpay_id.Text + "','"
            + txtpay_date.Text + "','"
            + ddlvendor.SelectedValue + "','"
            + txtbill_no.Text + "','"
            + pay_amount.Text + "','"
            + ddlpay_mode.SelectedValue + "','"
            + txtbank_name.Text + "','"
            + txtno.Text + "')";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.ExecuteNonQuery();
        conn.Close();

        allClear();
        lblmsg.Text = "Record saved";
    }

    protected void ibreset_Click(object sender, EventArgs e)
    {
        allClear();
    }

    protected void allClear()
    {
        txtbank_name.Text = "";
        txtbill_no.Text = "";
        txtno.Text = "";
        txtpay_date.Text = "";
        txtpay_id.Text = "";
        pay_amount.Text = "";
        lblmsg.Text = "";
        findid();
    }

    protected void ddlpay_mode_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlpay_mode.SelectedItem.ToString() == "Cash")
        {
            Label6.Visible = false;
            Label8.Visible = false;
            Label9.Visible = false;
            Label10.Visible = false;

            txtbank_name.Visible = false;
            txtbank_name.Text = "";

            txtno.Visible = false;
            txtno.Text = "";
        }
        else
        {
            Label6.Visible = true;
            Label8.Visible = true;
            Label9.Visible = true;
            Label10.Visible = true;

            txtbank_name.Visible = true;
            txtno.Visible = true;

            if (ddlpay_mode.SelectedItem.ToString() == "Cheque")
            {
                Label8.Text = "Cheque No.";
            }
            else
            {
                Label8.Text = "DD No.";
            }
        }
    }
}