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


public partial class cust_record : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(
        @"Data Source=.\SQLEXPRESS;
        AttachDbFilename=|DataDirectory|\erp.mdf;
        Integrated Security=True;
        User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_type"] == null)
                Response.Redirect("login.aspx");

            string userType = Session["user_type"].ToString();

            if (userType == "hr") Response.Redirect("hrhome.aspx");
            if (userType == "pu") Response.Redirect("puhome.aspx");
            if (userType == "st") Response.Redirect("sthome.aspx");
            if (userType == "sa") Response.Redirect("sahome.aspx");
            if (userType == "ac") Response.Redirect("achome.aspx");
        }
    }

    protected void btnModify_Click(object sender, EventArgs e)
    {
        string qry = "UPDATE cust_detail SET cust_name=@name, address=@address, contact_no=@contact WHERE cust_id=@id";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.Parameters.AddWithValue("@name", txtname.Text);
        cmd.Parameters.AddWithValue("@address", txtaddress.Text);
        cmd.Parameters.AddWithValue("@contact", txtcont.Text);
        cmd.Parameters.AddWithValue("@id", txtcust_id.Text);
        cmd.ExecuteNonQuery();
        conn.Close();

        ClearFields();
    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {
        string qry = "DELETE FROM cust_detail WHERE cust_id=@id";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.Parameters.AddWithValue("@id", txtcust_id.Text);
        cmd.ExecuteNonQuery();
        conn.Close();

        ClearFields();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string qry = "SELECT cust_id, cust_name, address, contact_no FROM cust_detail WHERE cust_name LIKE @name";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.Parameters.AddWithValue("@name", txtsearch.Text + "%");

        SqlDataReader dr = cmd.ExecuteReader();
        cust_grid.DataSource = dr;
        cust_grid.DataBind();
        conn.Close();
    }

    protected void cust_grid_SelectedIndexChanged(object sender, EventArgs e)
    {
        string qry = "SELECT * FROM cust_detail WHERE cust_id=@id";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.Parameters.AddWithValue("@id", cust_grid.SelectedDataKey.Value);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            txtcust_id.Text = dr["cust_id"].ToString();
            txtname.Text = dr["cust_name"].ToString();
            txtaddress.Text = dr["address"].ToString();
            txtcont.Text = dr["contact_no"].ToString();
        }

        conn.Close();
    }

    private void ClearFields()
    {
        txtcust_id.Text = "";
        txtname.Text = "";
        txtaddress.Text = "";
        txtcont.Text = "";
    }
}