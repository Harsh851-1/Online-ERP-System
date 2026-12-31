using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class purinv : System.Web.UI.Page
{
    SqlConnection SqlConn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\erp.mdf;Integrated Security=True;User Instance=True");

    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataSet ds = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["pur_id"] == null)
            {
                Label1.Text = "Session Expired";
                return;
            }

            try
            {
                SqlConn.Open();

                cmd.Connection = SqlConn;
                cmd.CommandType = CommandType.Text;

                cmd.CommandText = @"SELECT 
                                    pur_id, 
                                    pur_date, 
                                    bill_no, 
                                    item_name, 
                                    vend_name, 
                                    received_qty, 
                                    item_units,
                                    address,
                                    billed_amount
                                FROM viewPurchaseInvoice 
                                WHERE pur_id = @id";

                cmd.Parameters.Clear();
                cmd.Parameters.Add("@id", SqlDbType.Int).Value =
                    Convert.ToInt32(Session["pur_id"]);

                da.SelectCommand = cmd;

                ds.Clear();

                // ✅ FIX HERE
                da.Fill(ds, "viewPurchaseInvoice");

                if (ds.Tables["viewPurchaseInvoice"] != null &&
                    ds.Tables["viewPurchaseInvoice"].Rows.Count > 0)
                {
                    DataRow row = ds.Tables["viewPurchaseInvoice"].Rows[0];

                    Label2.Text = row["pur_id"].ToString();
                    Label3.Text = Convert.ToDateTime(row["pur_date"]).ToString("dd-MM-yyyy");
                    Label9.Text = row["bill_no"].ToString();
                    Label5.Text = row["item_name"].ToString();
                    Label6.Text = row["vend_name"].ToString();
                    Label8.Text = row["received_qty"].ToString();
                    Label11.Text = row["item_units"].ToString();
                    Label10.Text = row["address"].ToString();
                    Label7.Text = row["billed_amount"].ToString();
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
                if (SqlConn.State == ConnectionState.Open)
                    SqlConn.Close();
            }
        }
    }
}