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
using System.Globalization;   // ✅ ADD THIS

public partial class emp_reg : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\erp.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        // ✅ SESSION FIX (IMPORTANT)
        if (Session["user_type"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            findid();
        }
    }

    // ✅ AUTO ID
    protected void findid()
    {
        string qry = "SELECT ISNULL(MAX(emp_id),0)+1 FROM emp_detail";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);

        txtemp_id.Text = cmd.ExecuteScalar().ToString();

        conn.Close();
    }

    // ✅ RESET
    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtuser.Text = "";
        txtpassword.Text = "";
        txtrepassword.Text = "";
        txtname.Text = "";
        gender.ClearSelection();
        txtdob.Text = "";
        txtaddress.Text = "";
        txtcont.Text = "";
        txtemail.Text = "";
        txtbname.Text = "";
        txtacno.Text = "";
        error.Text = "";
    }

    // ✅ SUBMIT (MAIN FIX HERE)
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            conn.Open();

            // 🔥 CONVERT DATE CORRECTLY
            DateTime dob = DateTime.ParseExact(
                txtdob.Text,
                "dd/MMM/yyyy",   // must match CalendarExtender
                CultureInfo.InvariantCulture
            );

            string qry = @"INSERT INTO emp_detail
            (emp_id, desig_id, username, password, emp_name, gender, dob, address, contact_no, email_id, bank_name, b_acc_no)
            VALUES
            (@emp_id, @desig_id, @username, @password, @name, @gender, @dob, @address, @contact, @email, @bank, @accno)";

            SqlCommand cmd = new SqlCommand(qry, conn);

            // ✅ PARAMETERS (VERY IMPORTANT)
            cmd.Parameters.AddWithValue("@emp_id", txtemp_id.Text);
            cmd.Parameters.AddWithValue("@desig_id", ddldesig.SelectedValue);
            cmd.Parameters.AddWithValue("@username", txtuser.Text);
            cmd.Parameters.AddWithValue("@password", txtpassword.Text);
            cmd.Parameters.AddWithValue("@name", txtname.Text);
            cmd.Parameters.AddWithValue("@gender", gender.SelectedValue);
            cmd.Parameters.AddWithValue("@dob", dob); // ✅ FIXED
            cmd.Parameters.AddWithValue("@address", txtaddress.Text);
            cmd.Parameters.AddWithValue("@contact", txtcont.Text);
            cmd.Parameters.AddWithValue("@email", txtemail.Text);
            cmd.Parameters.AddWithValue("@bank", txtbname.Text);
            cmd.Parameters.AddWithValue("@accno", txtacno.Text);

            cmd.ExecuteNonQuery();
            conn.Close();

            // ✅ SUCCESS
            error.ForeColor = System.Drawing.Color.Green;
            error.Text = "Employee Registered Successfully!";

            findid();
            btnReset_Click(sender, e);
        }
        catch (Exception ex)
        {
            error.ForeColor = System.Drawing.Color.Red;
            error.Text = "Error: " + ex.Message;
        }
    }
}