using System;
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

public partial class _Default : System.Web.UI.Page
{
    string cs = @"Data Source=.\SQLEXPRESS;
                  AttachDbFilename=|DataDirectory|\erp.mdf;
                  Integrated Security=True;
                  User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Session.Clear();
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid)
            return;

        if (txtuser.Text.Length < 2)
        {
            error.Text = "Username must be at least 2 characters.";
            return;
        }

        string userType = txtuser.Text.Substring(0, 2);

        string query = "SELECT * FROM emp_detail WHERE username=@user AND password=@pass";

        try
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@user", txtuser.Text.Trim());
                    cmd.Parameters.AddWithValue("@pass", txtpass.Text.Trim());

                    conn.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            Session["emp_id"] = dr[0].ToString();
                            Session["desig_id"] = dr[1].ToString();
                            Session["username"] = dr[2].ToString();
                            Session["emp_name"] = dr[4].ToString();
                            Session["email_id"] = dr[9].ToString();
                            Session["user_type"] = userType;

                            dr.Close();

                            if (userType == "ad")
                                Response.Redirect("adminhome.aspx");
                            else if (userType == "hr")
                                Response.Redirect("hrhome.aspx");
                            else if (userType == "ac")
                                Response.Redirect("achome.aspx");
                            else if (userType == "pu")
                                Response.Redirect("puhome.aspx");
                            else if (userType == "st")
                                Response.Redirect("sthome.aspx");
                            else if (userType == "sa")
                                Response.Redirect("sahome.aspx");
                            else
                                error.Text = "Invalid User Type.";
                        }
                        else
                        {
                            error.Text = "Invalid Username or Password.";
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            error.Text = "Error: " + ex.Message;
        }
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtuser.Text = "";
        txtpass.Text = "";
        error.Text = "";
    }
}