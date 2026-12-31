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

public partial class profile : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");
    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack == false)
        {
            if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

            qry = "select * from emp_detail WHERE emp_id='" + Session["emp_id"].ToString() + "'";
            conn.Open();
            SqlCommand cmd = new SqlCommand(qry, conn);
            SqlDataReader sqldr = cmd.ExecuteReader();

            if (sqldr.Read() == true)
            {
                txtemp_id.Text = sqldr.GetValue(0).ToString();
                txtuser.Text = sqldr.GetValue(2).ToString();
                txtname.Text = sqldr.GetValue(4).ToString();
                txtgender.Text = sqldr.GetValue(5).ToString();
                txtdob.Text = sqldr.GetValue(6).ToString();
                txtaddress.Text = sqldr.GetValue(7).ToString();
                txtcont.Text = sqldr.GetValue(8).ToString();
                txtemail.Text = sqldr.GetValue(9).ToString();
                txtbname.Text = sqldr.GetValue(10).ToString();
                txtacno.Text = sqldr.GetValue(11).ToString();

            }
            else
            {
                lblmsg.Text = "No Record Found";            
            }

            sqldr.Close();
            conn.Close();
        }

    }
}
