using System;
using System.Data;
using System.Data.SqlClient;

public partial class salary_entry : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\erp.mdf;Integrated Security=True;User Instance=True");
    string qry;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_type"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (Session["user_type"].ToString() == "hr")
                Response.Redirect("hrhome.aspx");

            else if (Session["user_type"].ToString() == "pu")
                Response.Redirect("puhome.aspx");

            else if (Session["user_type"].ToString() == "st")
                Response.Redirect("sthome.aspx");

            else if (Session["user_type"].ToString() == "sa")
                Response.Redirect("sahome.aspx");

            findid();
            LoadEmployee();
        }
    }

    // LOAD EMPLOYEE
    private void LoadEmployee()
    {
        qry = "select * from emp_detail where username like 'hr%'";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);
        SqlDataReader dr = cmd.ExecuteReader();

        ddlemp.DataTextField = "emp_name";
        ddlemp.DataValueField = "emp_id";
        ddlemp.DataSource = dr;
        ddlemp.DataBind();

        dr.Close();
        conn.Close();
    }

    // GENERATE SALARY ID
    protected void findid()
    {
        qry = "select ISNULL(MAX(salary_id),0)+1 from salary_entry";

        conn.Open();
        SqlCommand cmd = new SqlCommand(qry, conn);

        txtsal_id.Text = cmd.ExecuteScalar().ToString();

        conn.Close();
    }

    // SUBMIT BUTTON
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            qry = @"INSERT INTO salary_entry
                    (salary_id,salary_date,emp_id,salary_month,salary_amount,pay_mode,bank_name,transaction_no)
                    VALUES
                    (@id,@date,@emp,@month,@amount,@mode,@bank,@no)";

            conn.Open();

            SqlCommand cmd = new SqlCommand(qry, conn);

            cmd.Parameters.AddWithValue("@id", txtsal_id.Text);
            cmd.Parameters.AddWithValue("@date", txtsal_date.Text);
            cmd.Parameters.AddWithValue("@emp", ddlemp.SelectedValue);
            cmd.Parameters.AddWithValue("@month", month.SelectedValue + "-" + year.SelectedValue);
            cmd.Parameters.AddWithValue("@amount", sal_amount.Text);
            cmd.Parameters.AddWithValue("@mode", ddlpay_mode.SelectedValue);
            cmd.Parameters.AddWithValue("@bank", txtbank_name.Text);
            cmd.Parameters.AddWithValue("@no", txtno.Text);

            cmd.ExecuteNonQuery();

            conn.Close();

            lblmsg.Text = "Salary Record Saved Successfully";

            clearAll();
        }
        catch (Exception ex)
        {
            lblmsg.Text = ex.Message;
        }
    }

    // RESET BUTTON
    protected void btnreset_Click(object sender, EventArgs e)
    {
        clearAll();
    }

    // CLEAR FORM
    protected void clearAll()
    {
        txtbank_name.Text = "";
        txtno.Text = "";
        txtsal_date.Text = "";
        sal_amount.Text = "";
        lblmsg.Text = "";

        findid();
    }

    // DEPARTMENT CHANGE
    protected void ddldept_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddldept.SelectedValue == "1")
            qry = "select * from emp_detail where username like 'hr%'";
        else if (ddldept.SelectedValue == "2")
            qry = "select * from emp_detail where username like 'ac%'";
        else if (ddldept.SelectedValue == "3")
            qry = "select * from emp_detail where username like 'pu%'";
        else if (ddldept.SelectedValue == "4")
            qry = "select * from emp_detail where username like 'st%'";
        else if (ddldept.SelectedValue == "5")
            qry = "select * from emp_detail where username like 'sa%'";
        else if (ddldept.SelectedValue == "6")
            qry = "select * from emp_detail where username like 'ad%'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);
        SqlDataReader dr = cmd.ExecuteReader();

        ddlemp.DataTextField = "emp_name";
        ddlemp.DataValueField = "emp_id";
        ddlemp.DataSource = dr;
        ddlemp.DataBind();

        dr.Close();
        conn.Close();
    }

    protected void ddlemp_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    protected void ddlpay_mode_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}