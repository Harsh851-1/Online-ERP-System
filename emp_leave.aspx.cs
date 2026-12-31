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
using System.Collections.Generic;
using System.Net;
using System.Net.Mail;

public partial class emp_leave : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\erp.mdf;Integrated Security=True;User Instance=True");

    string qry, ar;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillgrid();
        }
    }

    protected void fillgrid()
    {
        DataTable dt = new DataTable();

        SqlCommand cmd = new SqlCommand("SELECT * FROM viewLeaveApplication WHERE leave_status='Pending'", conn);
        SqlDataAdapter ad = new SqlDataAdapter(cmd);
        ad.Fill(dt);

        emp_leave123.DataSource = dt;
        emp_leave123.DataBind();
    }

    protected void emp_leave123_PageIndexChanging(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e)
    {
        emp_leave123.PageIndex = e.NewPageIndex;
        fillgrid();
    }

    protected void emp_leave123_SelectedIndexChanged(object sender, EventArgs e)
    {
    }

    protected void myquery(string leaveId)
    {
        string email = "";

        conn.Open();

        // UPDATE STATUS
        SqlCommand cmd = new SqlCommand(qry, conn);
        cmd.Parameters.AddWithValue("@id", leaveId);
        cmd.ExecuteNonQuery();

        // ✅ FIXED QUERY (email_id)
        SqlCommand cmd2 = new SqlCommand(
        "SELECT e.email_id FROM emp_detail e INNER JOIN leave_application l ON e.emp_id = l.emp_id WHERE l.leave_app_id=@id",
        conn);

        cmd2.Parameters.AddWithValue("@id", leaveId);

        SqlDataReader dr = cmd2.ExecuteReader();

        if (dr.Read())
        {
            email = dr["email_id"].ToString();
        }

        dr.Close();
        conn.Close();

        if (email == "")
        {
            Response.Write("Email not found");
            return;
        }

        // SEND EMAIL
        try
        {
            MailMessage msg = new MailMessage();
            msg.From = new MailAddress("ladh7841@gmail.com");
            msg.To.Add(email);
            msg.Subject = "Leave Status";
            msg.Body = ar;

            SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
            client.EnableSsl = true;
            client.Credentials = new NetworkCredential("ladh7841@gmail.com", "jzvo wbsl hobo igwv");

            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;

            client.Send(msg);

            Response.Write("Mail Sent Successfully");
        }
        catch (Exception ex)
        {
            Response.Write("Mail Error: " + ex.Message);
        }

        fillgrid();
    }

    protected void btnapprove_Click(object sender, EventArgs e)
    {
        if (emp_leave123.SelectedIndex == -1)
        {
            Response.Write("Select row first");
            return;
        }

        string id = emp_leave123.SelectedDataKey.Value.ToString();

        qry = "UPDATE leave_application SET leave_status='Approve' WHERE leave_app_id=@id";
        ar = "Your leave is Approved";

        myquery(id);
    }

    protected void btnreject_Click(object sender, EventArgs e)
    {
        if (emp_leave123.SelectedIndex == -1)
        {
            Response.Write("Select row first");
            return;
        }

        string id = emp_leave123.SelectedDataKey.Value.ToString();

        qry = "UPDATE leave_application SET leave_status='Reject' WHERE leave_app_id=@id";
        ar = "Your leave is Rejected";

        myquery(id);
    }
}