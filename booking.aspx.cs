using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;


public partial class booking : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserID"] == null)
            {
                // Redirect to login page if not logged in
                string script = "<script type='text/javascript'>alert('please Login first!'); setTimeout(function(){ window.location.href='userlogin.aspx'; }, 1000);</script>";
                Response.Write(script);

            }

            if (Request.QueryString["package_id"] != null)
            {
                int packageId = Convert.ToInt32(Request.QueryString["package_id"]);
                ViewState["package_id"] = packageId;

                // Fetch package details and display
                LoadPackageDetails(packageId);
            }
            else
            {
                Response.Write("<script>alert('please select package according to your event!'); window.location.href='packages.aspx';</script>");
            }
        }
    }

    private void LoadPackageDetails(int packageId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            string query = "SELECT name, price FROM packages WHERE package_id = @package_id";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@package_id", packageId);
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    //lblPackageName.Text = reader["name"].ToString();
                    // lblPackagePrice.Text = reader["price"].ToString();
                    ViewState["price"] = Convert.ToDecimal(reader["price"]);
                }
            }
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserID"]);
        int packageId = Convert.ToInt32(ViewState["package_id"]);
        string eventname = txtEventName.Text;
        DateTime eventDate = Convert.ToDateTime(txtEventDate.Text);
        int expectedGuests = Convert.ToInt32(txtGuests.Text);
        string contactNo = txtPhone.Text.Trim();
        string specialRequests = txtNotes.Text.Trim();
        decimal totalAmount = Convert.ToDecimal(ViewState["price"]);

        // Calculate Advance (20%) & Remaining (80%) Payment
        decimal advanceAmount = totalAmount * 0.20M; // 20% Advance Payment
        decimal remainingAmount = totalAmount - advanceAmount;

        string bookingStatus = "Payment Pending";  // Change from "Pending" to "Confirmed"
        string paymentStatus = "Advance Pending"; // Indicating that 20% advance is required
        DateTime bookingDate = DateTime.Now;

        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            SqlTransaction transaction = conn.BeginTransaction();

            try
            {
                int eventId;
                string getEventIdQuery = "SELECT event_id FROM packages WHERE package_id = @package_id";
                using (SqlCommand cmd = new SqlCommand(getEventIdQuery, conn, transaction))
                {
                    cmd.Parameters.AddWithValue("@package_id", packageId);
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                    {
                        eventId = Convert.ToInt32(result);
                    }
                    else
                    {
                        throw new Exception("Event not found for the selected package.");
                    }
                }

                // Insert into booking table and get booking_id
                string insertBookingQuery = @"INSERT INTO booking (User_id, package_id, event_id, ename, booking_date, event_date, total_amount, advance_amount, remaining_amount, booking_status, 
                                  payment_status, contact_no, special_requests) 
                                  OUTPUT INSERTED.booking_id
                                  VALUES (@User_id, @package_id, @event_id, @ename, @booking_date, @event_date, @total_amount, @advance_amount, @remaining_amount, @booking_status, 
                                  @payment_status, @contact_no, @special_requests);";

                int bookingId;
                using (SqlCommand cmd = new SqlCommand(insertBookingQuery, conn, transaction))
                {
                    cmd.Parameters.AddWithValue("@User_id", userId);
                    cmd.Parameters.AddWithValue("@package_id", packageId);
                    cmd.Parameters.AddWithValue("@event_id", eventId);
                    cmd.Parameters.AddWithValue("@ename", eventname);
                    cmd.Parameters.AddWithValue("@booking_date", bookingDate);
                    cmd.Parameters.AddWithValue("@event_date", eventDate);
                    cmd.Parameters.AddWithValue("@total_amount", totalAmount);
                    cmd.Parameters.AddWithValue("@advance_amount", advanceAmount);
                    cmd.Parameters.AddWithValue("@remaining_amount", remainingAmount);
                    cmd.Parameters.AddWithValue("@booking_status", bookingStatus);
                    cmd.Parameters.AddWithValue("@payment_status", paymentStatus);
                    cmd.Parameters.AddWithValue("@contact_no", contactNo);
                    cmd.Parameters.AddWithValue("@special_requests", specialRequests);

                    object bookingResult = cmd.ExecuteScalar();
                    bookingId = Convert.ToInt32(bookingResult); // Get the inserted booking_id
                }

                transaction.Commit();

                // Redirect user to Payment Page with advance amount
                string script = "<script type='text/javascript'>alert('Booking Request made successfully now pay advance to confirm it'); setTimeout(function(){ window.location.href='payments.aspx?booking_id=" + bookingId + "&amount=" + advanceAmount + "'; }, 1000);</script>";
                Response.Write(script);

            }
            catch (Exception ex)
            {
                //transaction.Rollback();
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }

    }
}