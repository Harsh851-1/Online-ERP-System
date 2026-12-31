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

public partial class reciept_entry : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;
AttachDbFilename=|DataDirectory|\erp.mdf;
Integrated Security=True;
User Instance=True");

    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            if (Session["user_type"] == null)
            {
                Response.Redirect("login.aspx");
            }

            findid();

        }

    }


    public void findid()
    {

        qry = "select MAX(rec_id) from receipt_entry";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            if (dr[0].ToString() == "")
                txtrec_id.Text = "1";

            else
                txtrec_id.Text = (Convert.ToInt32(dr[0]) + 1).ToString();

        }

        conn.Close();

    }



    protected void ibsubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into receipt_entry(rec_id,rec_date,cust_id,bill_no,rec_amount,rec_mode,bank_name,cheque_dd_no) values('" +

        txtrec_id.Text + "','" +

        txtrec_date.Text + "','" +

        ddlcustomer.SelectedValue + "','" +

        txtbill_no.Text + "','" +

        rec_amount.Text + "','" +

        ddlrec_mode.SelectedValue + "','" +

        txtbank_name.Text + "','" +

        txtno.Text + "')";


        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        lblmsg.Text = "Record Saved";

        allClear();

    }



    protected void ibreset_Click(object sender, EventArgs e)
    {

        allClear();

    }



    public void allClear()
    {

        txtbank_name.Text = "";
        txtbill_no.Text = "";
        txtno.Text = "";
        txtrec_date.Text = "";
        rec_amount.Text = "";
        lblmsg.Text = "";

        findid();

    }



    protected void ddlrec_mode_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (ddlrec_mode.SelectedItem.Text == "Cash")
        {

            Label6.Visible = false;
            Label8.Visible = false;
            txtbank_name.Visible = false;
            txtno.Visible = false;

        }

        else
        {

            Label6.Visible = true;
            Label8.Visible = true;
            txtbank_name.Visible = true;
            txtno.Visible = true;

        }

    }

}