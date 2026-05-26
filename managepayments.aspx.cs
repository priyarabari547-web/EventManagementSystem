using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class managepayments : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindPayments();
        }
    }

    private void BindPayments()
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT payment_id, User_id, Booking_id, Amount, Payment_Date, Payment_Status FROM payments";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvPayments.DataSource = dt;
                    gvPayments.DataBind();
                }
            }
        }
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT payment_id, User_id, Booking_id, Amount, Payment_Date, Payment_Status FROM payments WHERE User_id LIKE @search OR Booking_id LIKE @search";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@search", "%" + txtSearch.Text.Trim() + "%");
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvPayments.DataSource = dt;
                    gvPayments.DataBind();
                }
            }
        }
    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        string paymentId = btn.CommandArgument;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "DELETE FROM payments WHERE payment_id = @paymentId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@paymentId", paymentId);
                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
        }
        BindPayments();
    }
}