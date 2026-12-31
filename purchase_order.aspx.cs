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

public partial class purchase_order : System.Web.UI.Page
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

        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into purchase_order(po_id,po_date,req_date,vend_id,item_id,req_qty,price,gross_amount,tax_amount,net_amount) values('" + txtpo_id.Text + "','" + txtpo_date.Text + "','" + txtreq_date.Text + "','" + ddlvend_name.SelectedValue + "','" + ddlitm_name.SelectedValue + "','" + txtreq_qty.Text + "','" + txtprice.Text + "','" + txtgross_amt.Text + "','" + txttax_amt.Text + "','" + txtnet_amt.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        allClear();

        lblmsg.Text = "Record Saved";

    }

    protected void btnReset_Click(object sender, EventArgs e)
    {

        allClear();

    }

    protected void findid()
    {

        qry = "select MAX(po_id) from purchase_order";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            if (dr[0].ToString() == "")
                txtpo_id.Text = "1";

            else
                txtpo_id.Text = (Convert.ToInt32(dr[0]) + 1).ToString();

        }

        dr.Close();
        conn.Close();

    }

    protected void allClear()
    {

        txtgross_amt.Text = "";
        txtnet_amt.Text = "";
        txtpo_date.Text = "";
        txtprice.Text = "";
        txtreq_date.Text = "";
        txtreq_qty.Text = "";
        txttax_amt.Text = "";

        lblmsg.Text = "";
        lblreq.Text = "";

        findid();

    }

    protected void btnCalculate_Click(object sender, EventArgs e)
    {

        if (txtreq_qty.Text == "") txtreq_qty.Text = "0";
        if (txtprice.Text == "") txtprice.Text = "0";

        txtgross_amt.Text = Convert.ToString(Convert.ToDouble(txtreq_qty.Text) * Convert.ToDouble(txtprice.Text));

        if (txttax_amt.Text == "")
        {
            lblreq.Text = "Enter Tax Amount";
        }
        else
        {
            lblreq.Text = "";
            txtnet_amt.Text = Convert.ToString(Convert.ToDouble(txtgross_amt.Text) + Convert.ToDouble(txttax_amt.Text));
        }

    }

}
