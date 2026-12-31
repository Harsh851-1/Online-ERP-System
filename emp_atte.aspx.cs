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

public partial class emp_atte : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\erp.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDepartments();
            LoadEmployees("hr%");
            findid();
        }
    }

    void LoadDepartments()
    {
        SqlDataAdapter da = new SqlDataAdapter("select * from dept_master", conn);
        DataTable dt = new DataTable();
        da.Fill(dt);

        ddldept_name.DataSource = dt;
        ddldept_name.DataTextField = "dept_name";
        ddldept_name.DataValueField = "dept_id";
        ddldept_name.DataBind();
    }

    void LoadEmployees(string filter)
    {
        SqlDataAdapter da = new SqlDataAdapter("select * from emp_detail where username like @u", conn);
        da.SelectCommand.Parameters.Add("@u", SqlDbType.VarChar, 50).Value = filter;

        DataTable dt = new DataTable();
        da.Fill(dt);

        ddlemp_name.DataSource = dt;
        ddlemp_name.DataTextField = "emp_name";
        ddlemp_name.DataValueField = "emp_id";
        ddlemp_name.DataBind();
    }

    protected void findid()
    {
        conn.Open();
        SqlCommand cmd = new SqlCommand("select ISNULL(MAX(emp_atte_id),0)+1 from emp_atte", conn);
        txtemp_atte_id.Text = cmd.ExecuteScalar().ToString();
        conn.Close();
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        int present, absent, half;

        if (!int.TryParse(txtpresent.Text, out present) ||
            !int.TryParse(txtabsent.Text, out absent) ||
            !int.TryParse(txthalf.Text, out half))
        {
            lblmsg.Text = "Enter valid numbers!";
            return;
        }

        int total = present + absent + half;
        int year = Convert.ToInt32(ddlyear.SelectedValue);
        int daysInMonth = GetDaysInMonth(ddlmonth.SelectedValue, year);

        if (daysInMonth == 0)
        {
            lblmsg.Text = "Select Month!";
            return;
        }

        if (total != daysInMonth)
        {
            lblmsg.Text = "Total must be " + daysInMonth;
            return;
        }

        InsertAttendance(present, absent, half);
    }

    int GetDaysInMonth(string month, int year)
    {
        switch (month)
        {
            case "Jan": return 31;
            case "Feb": return DateTime.IsLeapYear(year) ? 29 : 28;
            case "Mar": return 31;
            case "Apr": return 30;
            case "May": return 31;
            case "Jun": return 30;
            case "Jul": return 31;
            case "Aug": return 31;
            case "Sep": return 30;
            case "Oct": return 31;
            case "Nov": return 30;
            case "Dec": return 31;
            default: return 0;
        }
    }

    void InsertAttendance(int present, int absent, int half)
    {
        string monthyear = ddlmonth.SelectedValue + "-" + ddlyear.SelectedValue;

        conn.Open();

        SqlCommand cmd = new SqlCommand(
        "INSERT INTO emp_atte(emp_atte_id,emp_id,month_year,present_day,absent_day,half_day) " +
        "VALUES(@id,@emp,@month,@p,@a,@h)", conn);

        // ✅ FIXED TYPES
        cmd.Parameters.Add("@id", SqlDbType.Int).Value = Convert.ToInt32(txtemp_atte_id.Text);
        cmd.Parameters.Add("@emp", SqlDbType.Int).Value = Convert.ToInt32(ddlemp_name.SelectedValue);
        cmd.Parameters.Add("@month", SqlDbType.VarChar, 20).Value = monthyear;
        cmd.Parameters.Add("@p", SqlDbType.Int).Value = present;
        cmd.Parameters.Add("@a", SqlDbType.Int).Value = absent;
        cmd.Parameters.Add("@h", SqlDbType.Int).Value = half;

        cmd.ExecuteNonQuery();
        conn.Close();

        lblmsg.ForeColor = System.Drawing.Color.Green;
        lblmsg.Text = "Attendance Saved Successfully!";

        Clear();
        findid();
    }

    void Clear()
    {
        txtpresent.Text = "";
        txtabsent.Text = "";
        txthalf.Text = "";
    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        Clear();
    }

    protected void ddldept_name_SelectedIndexChanged(object sender, EventArgs e)
    {
        string filter = "hr%";

        switch (ddldept_name.SelectedValue)
        {
            case "1": filter = "hr%"; break;
            case "2": filter = "ac%"; break;
            case "3": filter = "pu%"; break;
            case "4": filter = "st%"; break;
            case "5": filter = "sa%"; break;
        }

        LoadEmployees(filter);
    }
}