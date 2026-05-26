using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class mybookings : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBookings();
        }
    }

    private void LoadBookings()
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("userlogin.aspx"); // Ensure user is logged in
            return;
        }

        string userId = Session["UserID"].ToString();
        string query = @"
            SELECT 
                b.booking_id, b.ename, b.event_date, b.total_amount, b.booking_status,
                b.payment_status, p.name, e.event_name
            FROM booking b
            JOIN packages p ON b.package_id = p.package_id
            JOIN event_master e ON e.event_id = p.event_id
            WHERE b.User_id = @UserId
            ORDER BY b.booking_date DESC";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                rptBookings.DataSource = reader;
                rptBookings.DataBind();
            }
        }
    }

    protected void ViewDetails_Click(object sender, CommandEventArgs e)
    {
        string bookingId = e.CommandArgument.ToString();
        Response.Redirect("BookingDetails.aspx?booking_id=" + bookingId);
    }

    protected bool CanCancel(object eventDateObj)
    {
        DateTime eventDate = Convert.ToDateTime(eventDateObj);
        return eventDate > DateTime.Now.AddDays(3); // Allows cancellation only if event is more than 3 days away
    }

    protected void CancelBooking_Click(object sender, CommandEventArgs e)
    {
        string bookingId = e.CommandArgument.ToString();
        string query = "UPDATE booking SET booking_status = 'Cancelled' WHERE booking_id = @BookingId AND payment_status != 'Paid'";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@BookingId", bookingId);
                con.Open();
                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected == 0)
                {
                    // Show alert if cancellation is not allowed
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Paid bookings cannot be cancelled!');", true);
                }
            }
        }
        LoadBookings();
    }

    protected void MakePayment_Click(object sender, CommandEventArgs e)
    {
        int bookingId = Convert.ToInt32(e.CommandArgument);
        Response.Redirect("payments.aspx?booking_id=" + bookingId);
    }
     protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("booking.aspx");
    }

}
