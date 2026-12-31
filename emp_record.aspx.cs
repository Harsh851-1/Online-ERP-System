using System;
using System.Data;
using System.Data.SqlClient;

public partial class emp_record : System.Web.UI.Page
{

    SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;
AttachDbFilename=|DataDirectory|\erp.mdf;
Integrated Security=True;
User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadGrid();
        }
    }

    void LoadGrid()
    {
        string str = "SELECT emp_id,username,emp_name,gender,contact_no,email_id FROM emp_detail";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        emp_grid.DataSource = dr;

        emp_grid.DataBind();

        conn.Close();
    }

    protected void btnsearch_Click(object sender, EventArgs e)
    {

        string str = "SELECT emp_id,username,emp_name,gender,contact_no,email_id FROM emp_detail WHERE emp_name LIKE '" + txtsearch.Text + "%'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        emp_grid.DataSource = dr;

        emp_grid.DataBind();

        conn.Close();
    }

    protected void btndelete_Click(object sender, EventArgs e)
    {

        string qry = "DELETE from emp_detail WHERE emp_id='" + txtemp_id.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        LoadGrid();
    }

    protected void emp_grid_SelectedIndexChanged(object sender, EventArgs e)
    {

        string str = "SELECT * FROM emp_detail WHERE emp_id='" + emp_grid.SelectedRow.Cells[1].Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(str, conn);

        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {

            txtemp_id.Text = dr["emp_id"].ToString();
            ddldesig.SelectedValue = dr["desig_id"].ToString();
            txtuser.Text = dr["username"].ToString();
            txtpassword.Text = dr["password"].ToString();
            txtname.Text = dr["emp_name"].ToString();
            gender.SelectedValue = dr["gender"].ToString();
            txtdob.Text = Convert.ToDateTime(dr["dob"]).ToString("dd-MMM-yyyy");
            txtaddress.Text = dr["address"].ToString();
            txtcont.Text = dr["contact_no"].ToString();
            txtemail.Text = dr["email_id"].ToString();
            txtbname.Text = dr["bank_name"].ToString();
            txtacno.Text = dr["b_acc_no"].ToString();

        }

        conn.Close();
    }

    protected void btnmodify_Click(object sender, EventArgs e)
    {

        string qry = "UPDATE emp_detail SET " +
        "desig_id='" + ddldesig.SelectedValue + "'," +
        "username='" + txtuser.Text + "'," +
        "password='" + txtpassword.Text + "'," +
        "emp_name='" + txtname.Text + "'," +
        "gender='" + gender.SelectedValue + "'," +
        "dob='" + txtdob.Text + "'," +
        "address='" + txtaddress.Text + "'," +
        "contact_no='" + txtcont.Text + "'," +
        "email_id='" + txtemail.Text + "'," +
        "bank_name='" + txtbname.Text + "'," +
        "b_acc_no='" + txtacno.Text + "'" +
        " WHERE emp_id='" + txtemp_id.Text + "'";

        conn.Open();

        SqlCommand cmd = new SqlCommand(qry, conn);

        cmd.ExecuteNonQuery();

        conn.Close();

        LoadGrid();
    }

}