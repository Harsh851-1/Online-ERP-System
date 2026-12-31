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
using System.Net;
using System.Net.Mail;

public partial class ForgotPassword : System.Web.UI.Page
{
    string cs = @"Data Source=.\SQLEXPRESS;
    AttachDbFilename=|DataDirectory|\erp.mdf;
    Integrated Security=True;
    User Instance=True";

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(cs);
        con.Open();

        // Check user
        SqlCommand checkCmd = new SqlCommand(
        "SELECT * FROM emp_detail WHERE Username=@Username AND Email_id=@Email", con);

        checkCmd.Parameters.AddWithValue("@Username", txtuser.Text);
        checkCmd.Parameters.AddWithValue("@Email", txtemail.Text);

        SqlDataReader dr = checkCmd.ExecuteReader();

        if (dr.Read())
        {
            dr.Close();

            // Update password
            SqlCommand updateCmd = new SqlCommand(
            "UPDATE emp_detail SET Password=@Password WHERE Username=@Username", con);

            updateCmd.Parameters.AddWithValue("@Password", txtpass.Text);
            updateCmd.Parameters.AddWithValue("@Username", txtuser.Text);

            updateCmd.ExecuteNonQuery();

            lblResult.Text = "Password updated successfully.";
            error.Text = "";
        }
        else
        {
            error.Text = "Invalid Username or Email";
            lblResult.Text = "";
        }

        con.Close();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtuser.Text = "";
        txtemail.Text = "";
        txtpass.Text = "";
        error.Text = "";
        lblResult.Text = "";
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("Login.aspx");
    }
}