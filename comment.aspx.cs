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



public partial class comment : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_type"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (Session["user_type"].ToString() == "hr")
            {
                Response.Redirect("hrhome.aspx");
            }
            else if (Session["user_type"].ToString() == "ac")
            {
                Response.Redirect("achome.aspx");
            }
            else if (Session["user_type"].ToString() == "st")
            {
                Response.Redirect("sthome.aspx");
            }
        }
    }

    // ===== SUBMIT BUTTON =====
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string commentText = txtcomment.Text;

            NetworkCredential loginInfo =
                new NetworkCredential("parulerpsystem@gmail.com", "parulerp");

            MailMessage msg = new MailMessage();
            msg.From = new MailAddress("parulerpsystem@gmail.com");
            msg.To.Add(new MailAddress("mnsaraswala@yahoo.co.in"));
            msg.Subject = "ERP Comments";
            msg.Body = commentText;
            msg.IsBodyHtml = true;

            SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
            client.EnableSsl = true;
            client.UseDefaultCredentials = false;
            client.Credentials = loginInfo;

            client.Send(msg);

            lblmsg.Text = "Comment successfully sent.";
            txtcomment.Text = "";
        }
        catch (Exception ex)
        {
            lblmsg.Text = "Error sending comment: " + ex.Message;
        }
    }

    // ===== RESET BUTTON =====
    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtcomment.Text = "";
        lblmsg.Text = "";
    }
}