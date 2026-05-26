using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class manageevents : System.Web.UI.Page
{
    string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
            }
        }

        private void LoadEvents(string searchQuery = "")
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT event_id, event_name, event_type FROM event_master";
                if (!string.IsNullOrEmpty(searchQuery))
                {
                    query += " WHERE event_name LIKE @search OR event_type LIKE @search";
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

                    GridViewEvents.DataSource = dt;
                    GridViewEvents.DataBind();
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadEvents(txtSearch.Text.Trim());
        }

        protected void GridViewEvents_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewEvents.EditIndex = e.NewEditIndex;
            LoadEvents();
        }

        protected void GridViewEvents_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = GridViewEvents.Rows[e.RowIndex];
            int eventID = Convert.ToInt32(GridViewEvents.DataKeys[e.RowIndex].Value);
            string eventName = ((TextBox)row.Cells[1].Controls[0]).Text;
            string eventType = ((TextBox)row.Cells[2].Controls[0]).Text;


            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE event_master SET event_name=@name, event_type=@type WHERE event_id=@id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@name", eventName);
                    cmd.Parameters.AddWithValue("@type", eventType);
                    cmd.Parameters.AddWithValue("@id", eventID);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            GridViewEvents.EditIndex = -1;
            LoadEvents();
        }

        protected void GridViewEvents_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewEvents.EditIndex = -1;
            LoadEvents();
        }

        protected void GridViewEvents_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int eventID = Convert.ToInt32(GridViewEvents.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM event_master WHERE event_id=@id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", eventID);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            LoadEvents();
        }
    }
