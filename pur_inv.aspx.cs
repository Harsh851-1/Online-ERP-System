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

public partial class pur_inv : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {

            if (Session["user_type"].ToString() == "hr")
            {
                Response.Redirect("hrhome.aspx");
            }

            else if (Session["user_type"].ToString() == "st")
            {
                Response.Redirect("sthome.aspx");
            }

            else if (Session["user_type"].ToString() == "sa")
            {
                Response.Redirect("sahome.aspx");
            }

            else if (Session["user_type"].ToString() == "ac")
            {
                Response.Redirect("achome.aspx");
            }

            else if (Session["user_type"].ToString() == "")
            {
                Response.Redirect("login.aspx");
            }

        }

    }

    protected void btnGenerate_Click(object sender, EventArgs e)
    {

        Session["pur_id"] = 1; // dynamic ID from GridView
        Response.Redirect("purinv.aspx");

    }

    protected void salinv123_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

}