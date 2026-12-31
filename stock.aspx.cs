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

public partial class stock : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_type"].ToString() == "hr")
            {
                Response.Redirect("hrhome.aspx");
            }

            else if (Session["user_type"].ToString() == "pu")
            {
                Response.Redirect("puhome.aspx");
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
    protected void stock123_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
    {

    }
}
