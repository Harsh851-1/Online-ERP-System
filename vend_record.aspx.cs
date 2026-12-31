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

public partial class vend_record : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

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

        }

    }

    protected void btnModify_Click(object sender, EventArgs e)
    {

        string qry;

        qry = "UPDATE vend_detail SET vend_name='" + txtname.Text + "',address='" + txtaddress.Text + "',contact_no='" + txtcont.Text + "' WHERE vend_id='" + txtvend_id.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        txtaddress.Text = "";
        txtcont.Text = "";
        txtname.Text = "";
        txtvend_id.Text = "";

    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {

        string qry;

        qry = "DELETE from vend_detail WHERE vend_id='" + txtvend_id.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        txtaddress.Text = "";
        txtcont.Text = "";
        txtname.Text = "";
        txtvend_id.Text = "";

    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {

        string str;

        str = "SELECT vend_id,vend_name,address,contact_no from vend_detail WHERE vend_name LIKE '" + txtsearch.Text + "%'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        vend_grid.DataSource = dr;

        vend_grid.DataBind();

        conn.Close();

    }

    protected void vend_grid_SelectedIndexChanged(object sender, EventArgs e)
    {

        string str;

        str = "SELECT * FROM vend_detail WHERE vend_name = '" + vend_grid.SelectedRow.Cells[2].Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            txtvend_id.Text = dr.GetValue(0).ToString();
            txtname.Text = dr.GetValue(1).ToString();
            txtaddress.Text = dr.GetValue(2).ToString();
            txtcont.Text = dr.GetValue(3).ToString();

        }

        conn.Close();

    }

}