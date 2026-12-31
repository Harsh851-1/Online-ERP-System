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

public partial class leave : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

            findid();
        }
    }

    protected void findid()
    {
        qry = "select MAX(leave_app_id) from leave_application";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        SqlDataReader sqldr = cmd.ExecuteReader();

        if (sqldr.Read())
        {
            if (sqldr.GetValue(0).ToString() == "")
            {
                txtleave_id.Text = "1";
            }
            else
            {
                txtleave_id.Text = Convert.ToString(Convert.ToInt32(sqldr.GetValue(0)) + 1);
            }
        }

        sqldr.Close();
        conn.Close();
    }

    protected void allclear()
    {
        txtleave_to_date.Text = "";
        txtleave_app.Text = "";
        txtleave_from_date.Text = "";
        txtreason.Text = "";
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        conn.Open();

        qry = "insert into leave_application(leave_app_id,leave_app_date,emp_id,leave_from_date,leave_to_date,reason,leave_status) values('"
        + txtleave_id.Text + "','"
        + txtleave_app.Text + "','"
        + ddlempname.SelectedValue + "','"
        + txtleave_from_date.Text + "','"
        + txtleave_to_date.Text + "','"
        + txtreason.Text + "','"
        + txtstatus.Text + "')";

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        allclear();

        lblmsg.Text = "Leave Submitted";

        findid();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        allclear();
    }

    protected void ddlempname_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}