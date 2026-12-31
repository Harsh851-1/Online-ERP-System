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

public partial class change_password : System.Web.UI.Page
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
            // Clear textboxes
            txtcurpass.Text = "";
            txtnewpass.Text = "";
            txtrepass.Text = "";

            // Session check
            if (Session["user_type"] == null || Session["username"] == null)
            {
                Response.Redirect("login.aspx");
            }
        }
    }

    // ===== SUBMIT BUTTON =====
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (txtnewpass.Text != txtrepass.Text)
        {
            lblmsg.Text = "New passwords do not match.";
            return;
        }

        try
        {
            conn.Open();

            // Check current password
            string checkQuery = "SELECT COUNT(*) FROM emp_detail WHERE username=@username AND password=@password";

            SqlCommand cmdCheck = new SqlCommand(checkQuery, conn);
            cmdCheck.Parameters.AddWithValue("@username", Session["username"].ToString());
            cmdCheck.Parameters.AddWithValue("@password", txtcurpass.Text);

            int count = (int)cmdCheck.ExecuteScalar();

            if (count > 0)
            {
                // Update password
                string updateQuery = "UPDATE emp_detail SET password=@newpass WHERE username=@username";

                SqlCommand cmdUpdate = new SqlCommand(updateQuery, conn);
                cmdUpdate.Parameters.AddWithValue("@newpass", txtnewpass.Text);
                cmdUpdate.Parameters.AddWithValue("@username", Session["username"].ToString());

                cmdUpdate.ExecuteNonQuery();

                lblmsg.Text = "Password changed successfully.";
            }
            else
            {
                lblmsg.Text = "Current password is incorrect.";
            }
        }
        catch (Exception ex)
        {
            lblmsg.Text = "Error: " + ex.Message;
        }
        finally
        {
            conn.Close();
        }
    }

    // ===== RESET BUTTON =====
    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtcurpass.Text = "";
        txtnewpass.Text = "";
        txtrepass.Text = "";
        lblmsg.Text = "";
    }
}