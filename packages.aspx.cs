using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class packages : System.Web.UI.Page
{
    string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadPackages(); // Load all packages initially
        }
    }
    protected void LoadPackages(string eventId = "0")
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM packages";

            if (eventId != "0")
            {
                query += " WHERE event_id = @EventId"; // Apply filtering
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (eventId != "0")
                {
                    cmd.Parameters.AddWithValue("@EventId", eventId);
                }

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                DataTable dt = new DataTable();
                dt.Load(reader);
                rptPackages.DataSource = dt;
                rptPackages.DataBind();

                lblMessage.Visible = (dt.Rows.Count < 3);
            }
        }
    }


    protected void ApplyFilter(object sender, EventArgs e)
    {
        string selectedEventId = ddlFilter.SelectedValue;
        LoadPackages(selectedEventId); // Reload packages based on filter
    }
    protected void BookNow_Click(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        string packageId = btn.CommandArgument;

        if (Session["UserID"] == null)
        {
           // Response.Redirect("userlogin.aspx");
            string script = "<script type='text/javascript'>alert('please Login first!'); setTimeout(function(){ window.location.href='userlogin.aspx'; }, 1000);</script>";
            Response.Write(script);
        }
        else
        {
            Response.Redirect("booking.aspx?package_id=" + packageId);

        }
    }

}