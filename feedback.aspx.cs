using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class feedback : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            PopulateEventDropdown();
        }
    }


    private void PopulateEventDropdown()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                conn.Open();
                // Join packages with event_master to get event_id using event_name
                string query = "SELECT event_id, event_name FROM event_master";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    SqlDataReader reader = cmd.ExecuteReader();

                    ddlEvent.DataSource = reader;
                    ddlEvent.DataTextField = "event_name"; // Display event name
                    ddlEvent.DataValueField = "event_id"; // Store event_id
                    ddlEvent.DataBind();
                }

                // Add a default "Select Event" option
                ddlEvent.Items.Insert(0, new ListItem("-- Select Event --", "0"));
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading events: " + ex.Message;
                lblMessage.CssClass = "text-danger";
            }
        }
    }

    
    protected void SubmitFeedback(object sender, EventArgs e)
    {
        // Ensure the user is logged in
        if (Session["UserID"] == null)
        {
            lblMessage.Text = "You must be logged in to submit feedback.";
            lblMessage.CssClass = "text-danger";
            return;
        }

        int userId = Convert.ToInt32(Session["UserID"]); // Get user ID from session
        int eventId = Convert.ToInt32(ddlEvent.SelectedValue); // Selected event ID

        // Retrieve rating from the form safely
        string ratingValue = Request.Form["rating"];
        int rating = 0;

        if (string.IsNullOrEmpty(ratingValue) || !int.TryParse(ratingValue, out rating))
        {
            lblMessage.Text = "Please provide a rating.";
            lblMessage.CssClass = "text-danger";
            return;
        }

        string comments = txtComments.Text.Trim(); // Get comments

        // Insert feedback into the database
        bool isSuccess = InsertFeedback(userId, eventId, rating, comments);

        if (isSuccess)
        {
            lblMessage.Text = "Feedback submitted successfully!";
            lblMessage.CssClass = "text-success";

            // Optionally, clear fields after submission
            ddlEvent.SelectedIndex = 0;
            txtComments.Text = "";
        }
        else
        {
            lblMessage.Text = "Failed to submit feedback.";
            lblMessage.CssClass = "text-danger";
        }
    }

    private bool InsertFeedback(int userId, int eventId, int rating, string comments)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                conn.Open();

                string query = "INSERT INTO feedback (user_id, event_id, rating, comments, feedback_date) " +
                               "VALUES (@UserId, @EventId, @Rating, @Comments, @FeedbackDate)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    // Add parameters to the query to prevent SQL injection
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@EventId", eventId);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@Comments", comments ?? (object)DBNull.Value); // Handle null comments
                    cmd.Parameters.AddWithValue("@FeedbackDate", DateTime.Now);
                    cmd.ExecuteNonQuery();
                    return true;
                    //int result = cmd.ExecuteNonQuery(); // Executes the query
                    //return result > 0; // Returns true if the feedback was inserted
                }
            }
            catch (Exception ex)
            {
                // Handle exceptions, e.g., log them
                Console.WriteLine(ex.Message);
                return false;
            }
        }
    } 
}