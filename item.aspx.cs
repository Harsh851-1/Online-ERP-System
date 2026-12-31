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

public partial class item : System.Web.UI.Page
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

            else if (Session["user_type"].ToString() == "sa")
                Response.Redirect("sahome.aspx");

            else if (Session["user_type"].ToString() == "ac")
                Response.Redirect("achome.aspx");

            else if (Session["user_type"].ToString() == "")
                Response.Redirect("login.aspx");

            findid();

        }

    }

    protected void findid()
    {

        qry = "select MAX(item_id) from item_master";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            if (dr.GetValue(0).ToString() == "")
                txtitemid.Text = "1";

            else
                txtitemid.Text = Convert.ToString(Convert.ToInt32(dr.GetValue(0).ToString()) + 1);

        }

        conn.Close();

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        qry = "insert into item_master(item_id,item_name,item_units) values('" + txtitemid.Text + "','" + txtname.Text + "','" + txtunit.Text + "')";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        lblmsg.Text = "Records Successfully Inserted...";

        txtname.Text = "";
        txtunit.Text = "";

        findid();

    }

    protected void btnModify_Click(object sender, EventArgs e)
    {

        qry = "update item_master set item_name='" + txtname.Text + "',item_units='" + txtunit.Text + "' where item_id='" + txtitemid.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        lblmsg.Text = "Records Successfully Updated...";

        txtname.Text = "";
        txtunit.Text = "";

        findid();

    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {

        qry = "delete from item_master where item_id='" + txtitemid.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        lblmsg.Text = "Records Successfully Deleted...";

        txtname.Text = "";
        txtunit.Text = "";

        findid();

    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {

        string str = "SELECT * from item_master WHERE item_name LIKE '" + txtsearch.Text + "%'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        item123.DataSource = dr;
        item123.DataBind();

        conn.Close();

        lblmsg.Text = "";

    }

    protected void item123_SelectedIndexChanged(object sender, EventArgs e)
    {

        string str = "SELECT * FROM item_master WHERE item_name='" + item123.SelectedRow.Cells[2].Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            txtitemid.Text = dr.GetValue(0).ToString();
            txtname.Text = dr.GetValue(1).ToString();
            txtunit.Text = dr.GetValue(2).ToString();

        }

        conn.Close();

    }

}
