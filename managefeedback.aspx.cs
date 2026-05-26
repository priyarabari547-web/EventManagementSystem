using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;


public partial class managefeedback : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
 
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedback();
            }
        }

        private void LoadFeedback(string searchQuery = "")
        {
            
                string query = "SELECT feedback_id, User_id, event_id, rating, comments, feedback_date FROM feedback WHERE User_id LIKE @Search OR event_id LIKE @Search ORDER BY feedback_date DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                
                    cmd.Parameters.AddWithValue("@Search", "%" + searchQuery + "%");
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvFeedback.DataSource = dt;
                    gvFeedback.DataBind();
                
            
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadFeedback(txtSearch.Text.Trim());
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int feedbackId = Convert.ToInt32(btn.CommandArgument);

            
                string query = "DELETE FROM feedback WHERE feedback_id = @FeedbackID";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@FeedbackID", feedbackId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            
            LoadFeedback();
        }
    }



    
