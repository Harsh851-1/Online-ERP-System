using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Xml.Linq;

public partial class AfterLogin : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user_type"].ToString() == "hr")
        {
            pnlhr.Visible = true;
        }
        else if (Session["user_type"].ToString() == "ad")
        {
            pnladmin.Visible = true;
        }
        else if (Session["user_type"].ToString() == "pu")
        {
            pnlpu.Visible = true;
        }
        else if (Session["user_type"].ToString() == "sa")
        {
            pnlsa.Visible = true;
        }
        else if (Session["user_type"].ToString() == "ac")
        {
            pnlac.Visible = true;
        }
        else if (Session["user_type"].ToString() == "st")
        {
            pnlstr.Visible = true;
        }
       
           
        
        if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }
        lblwelcome.Text = "Welcome " + Session["username"].ToString();
    }
    
}
