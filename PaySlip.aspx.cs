using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class PaySlip : System.Web.UI.Page
{
    SqlConnection SqlConn = new SqlConnection(
        "Data Source=.\\SQLEXPRESS;AttachDbFilename=|DataDirectory|\\erp.mdf;Integrated Security=True;User Instance=True");

    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataSet ds = new DataSet();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["salaryattid"] == null)
            {
                Label1.Text = "Session Expired";
                return;
            }

            try
            {
                SqlConn.Open();

                cmd.Connection = SqlConn;
                cmd.CommandType = CommandType.Text;

                cmd.CommandText = "SELECT emp_id, emp_name, month_year, basic_salary, netsalary, grosssalary, desig_name FROM viewsalaryslip WHERE emp_atte_id=@id";

                cmd.Parameters.Clear();
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = Convert.ToInt32(Session["salaryattid"]);

                da.SelectCommand = cmd;

                ds.Clear();
                da.Fill(ds, "viewsalaryslip");

                SqlConn.Close();

                if (ds.Tables["viewsalaryslip"].Rows.Count > 0)
                {
                    DataRow row = ds.Tables["viewsalaryslip"].Rows[0];

                    Label2.Text = row["emp_id"].ToString();
                    Label3.Text = row["emp_name"].ToString();
                    Label5.Text = row["month_year"].ToString();
                    Label6.Text = row["basic_salary"].ToString();
                    Label7.Text = row["netsalary"].ToString();
                    Label8.Text = row["grosssalary"].ToString();
                    Label9.Text = row["desig_name"].ToString();
                }
                else
                {
                    Label1.Text = "No Data Found";
                }
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }
            finally
            {
                SqlConn.Close();
            }
        }
    }
}