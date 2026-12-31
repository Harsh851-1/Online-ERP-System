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


public partial class sales_order : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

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

            else if (Session["user_type"].ToString() == "ac")
                Response.Redirect("achome.aspx");

            else if (Session["user_type"].ToString() == "")
                Response.Redirect("login.aspx");

            findid();

        }

    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into sales_order(so_no,so_date,cust_id,item_id,so_qty,price,gross_amount,tax_amount,net_amount) values('"
        + txtso_id.Text + "','"
        + txtso_date.Text + "','"
        + ddlcust_name.SelectedValue + "','"
        + ddlitm_name.SelectedValue + "','"
        + txtso_qty.Text + "','"
        + txtprice.Text + "','"
        + txtgross_amt.Text + "','"
        + txttax_amt.Text + "','"
        + txtnet_amt.Text + "')";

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


    protected void btnCalculate_Click(object sender, EventArgs e)
    {

        txtgross_amt.Text = Convert.ToString(
        Convert.ToDouble(txtso_qty.Text) * Convert.ToDouble(txtprice.Text));

        if (txttax_amt.Text == "")
        {
            lblreq.Text = "Enter Tax Amount";
        }
        else
        {
            lblreq.Text = "";

            txtnet_amt.Text = Convert.ToString(
            Convert.ToDouble(txtgross_amt.Text) + Convert.ToDouble(txttax_amt.Text));
        }

    }


    protected void findid()
    {

        qry = "select MAX(so_no) from sales_order";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {

            if (sqldr.GetValue(0).ToString() == "")
                txtso_id.Text = "1";

            else
                txtso_id.Text = Convert.ToString(
                Convert.ToInt32(sqldr.GetValue(0).ToString()) + 1);

        }

        sqldr.Close();

        conn.Close();

    }


    protected void allClear()
    {

        txtgross_amt.Text = "";
        txtnet_amt.Text = "";
        txtso_date.Text = "";
        txtso_id.Text = "";
        txtprice.Text = "";
        txtso_qty.Text = "";
        txttax_amt.Text = "";
        lblmsg.Text = "";

        findid();

    }

}