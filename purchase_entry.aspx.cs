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


public partial class purchase_entry : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");
    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            if (Session["user_type"].ToString() == "hr")
                Response.Redirect("hrhome.aspx");

            else if (Session["user_type"].ToString() == "st")
                Response.Redirect("sthome.aspx");

            else if (Session["user_type"].ToString() == "sa")
                Response.Redirect("sahome.aspx");

            else if (Session["user_type"].ToString() == "ac")
                Response.Redirect("achome.aspx");

            else if (Session["user_type"].ToString() == "")
                Response.Redirect("login.aspx");

            findid();
            ddlitm_name.Enabled = false;

        }

    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into purchase_entry(pur_id,pur_date,po_id,bill_no,item_id,received_qty,billed_amount) values('" + txtpur_id.Text + "','" + txtpur_date.Text + "','" + ddlpo_id.SelectedValue + "','" + txtbill_no.Text + "','" + ddlitm_name.SelectedValue + "','" + txtrec_qty.Text + "','" + txtbill_amt.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        allClear();

        lblmsg.Text = "Record Saved Successfully";

    }


    protected void btnReset_Click(object sender, EventArgs e)
    {

        allClear();

    }


    protected void findid()
    {

        qry = "select MAX(pur_id) from purchase_entry";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            if (dr[0].ToString() == "")
                txtpur_id.Text = "1";

            else
                txtpur_id.Text = (Convert.ToInt32(dr[0]) + 1).ToString();

        }

        dr.Close();

        conn.Close();

    }


    protected void allClear()
    {

        txtbill_amt.Text = "";
        txtbill_no.Text = "";
        txtpur_date.Text = "";
        txtrec_qty.Text = "";

        findid();

        lblmsg.Text = "";

    }


    protected void ddlpo_id_SelectedIndexChanged(object sender, EventArgs e)
    {

        qry = "select item_id from purchase_order where po_id='" + ddlpo_id.SelectedValue + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            ddlitm_name.SelectedValue = dr[0].ToString();
            ddlitm_name.Enabled = false;

        }

        dr.Close();

        conn.Close();

    }

}
