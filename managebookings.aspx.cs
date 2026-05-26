using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class managebookings : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("userlogin.aspx"); // Ensure admin is logged in
            }
            LoadBookings();
        }
    }

    private void LoadBookings(string searchQuery = "")
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT booking_id, ename, booking_date, event_date, total_amount, advance_amount, remaining_amount, booking_status, payment_status, contact_no FROM booking";
            if (!string.IsNullOrEmpty(searchQuery))
            {
                query += " WHERE ename LIKE @search";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(searchQuery))
                {
                    cmd.Parameters.AddWithValue("@search", "%" + searchQuery + "%");
                }

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                GridViewBookings.DataSource = dt;
                GridViewBookings.DataBind();
            }
        }
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        LoadBookings(txtSearch.Text.Trim());
    }

    protected void GridViewBookings_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewBookings.EditIndex = e.NewEditIndex;
        LoadBookings();
    }

    protected void GridViewBookings_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GridViewRow row = GridViewBookings.Rows[e.RowIndex];
        int bookingID = Convert.ToInt32(GridViewBookings.DataKeys[e.RowIndex].Value);
        string bookingStatus = ((DropDownList)row.FindControl("ddlBookingStatus")).SelectedValue;
        string paymentStatus = ((DropDownList)row.FindControl("ddlPaymentStatus")).SelectedValue;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE booking SET booking_status = @booking_status, payment_status = @payment_status WHERE booking_id = @id";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@booking_status", bookingStatus);
                cmd.Parameters.AddWithValue("@payment_status", paymentStatus);
                cmd.Parameters.AddWithValue("@id", bookingID);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            string query1 = "UPDATE payments SET payment_status = @payment_status WHERE booking_id = @id";
            using (SqlCommand cmd = new SqlCommand(query1, con))
            {
                cmd.Parameters.AddWithValue("@payment_status", paymentStatus);
                cmd.Parameters.AddWithValue("@id", bookingID);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

        }

        GridViewBookings.EditIndex = -1;
        LoadBookings();
    }

    protected void GridViewBookings_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewBookings.EditIndex = -1;
        LoadBookings();
    }
}