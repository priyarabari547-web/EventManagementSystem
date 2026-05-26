using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
public partial class payments : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("userlogin.aspx"); // Ensure user is logged in
            }

            if (Request.QueryString["booking_id"] != null)
            {
                ViewState["booking_id"] = Convert.ToInt32(Request.QueryString["booking_id"]);
                LoadBookingDetails();
            }
            else
            {
                Response.Redirect("Booking.aspx");
            }
        }
    }
    private void LoadBookingDetails()
    {
        int bookingId = Convert.ToInt32(ViewState["booking_id"]);
        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();
            string query = "SELECT total_amount FROM booking WHERE booking_id = @BookingID";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@BookingID", bookingId);
                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    decimal totalAmount = Convert.ToDecimal(result);
                    decimal advanceAmount = totalAmount * 0.20M; // 20% advance
                    txtAdvanceAmount.Text = advanceAmount.ToString();
                }
            }
        }
    }
    protected void btnPay_Click(object sender, EventArgs e)
    {
        int bookingId = Convert.ToInt32(ViewState["booking_id"]);
        int userId = Convert.ToInt32(Session["UserID"]);
        decimal advanceAmount = Convert.ToDecimal(txtAdvanceAmount.Text);

        string connString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connString))
        {
            conn.Open();
            SqlTransaction transaction = conn.BeginTransaction();

            try
            {
                // Insert Advance Payment Record
                string insertQuery = @"INSERT INTO payments (User_id, booking_id, Cardholder_Name, Card_Number, Expiry_Date, CVV, Amount, Payment_Date,Payment_Status) 
                                       VALUES (@UserID, @BookingID, @CardName, @CardNumber, @Expiry, @CVV, @Amount, GETDATE(),'Advance Paid')";

                using (SqlCommand cmd = new SqlCommand(insertQuery, conn, transaction))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@BookingID", bookingId);
                    cmd.Parameters.AddWithValue("@CardName", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@CardNumber", txtCardNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@Expiry", txtExpiry.Text.Trim());
                    cmd.Parameters.AddWithValue("@CVV", txtCVV.Text.Trim());
                    cmd.Parameters.AddWithValue("@Amount", advanceAmount);
                    cmd.ExecuteNonQuery();
                }

                // Update Booking Table Payment Status to "Partially Paid"
                string updateQuery = "UPDATE booking SET booking_status='Confirmed', payment_status = 'Partially Paid' WHERE booking_id = @BookingID";

                using (SqlCommand cmdUpdate = new SqlCommand(updateQuery, conn, transaction))
                {
                    cmdUpdate.Parameters.AddWithValue("@BookingID", bookingId);
                    cmdUpdate.ExecuteNonQuery();
                }

                transaction.Commit();

                // Redirect to User Dashboard or Confirmation Page
               // Response.Write("<script>alert('Advance Payment successful. Remaining balance to be paid offline.');</script>");
                //Response.Redirect("feedback.aspx");
                string script = "<script type='text/javascript'>alert('Advance Payment successful. Remaining balance to be paid offline.'); setTimeout(function(){ window.location.href='feedback.aspx'; }, 1000);</script>";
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
    
