using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;


public partial class userprofile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
            if (!IsPostBack)
            {
                LoadUserData();
            }
    }
      private void LoadUserData()
        {
            // Suppose user ID is stored in session after login
            if (Session["UserID"] == null)
            {
                Response.Redirect("userlogin.aspx"); // Ensure user is logged in
            }
            else
            {
                string userId = Session["UserID"].ToString();
                if (!string.IsNullOrEmpty(userId))
                {
                    string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();
                        string query = "SELECT name,Email_id, contact_no, Address FROM user_master WHERE User_id = @User_id";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@User_id", userId);
                            SqlDataReader reader = cmd.ExecuteReader();
                            if (reader.Read())
                            {
                                txtName.Text = reader["name"].ToString();
                                txtEmail.Text = reader["Email_id"].ToString();
                                txtPhone.Text = reader["Contact_no"].ToString();
                                txtAddress.Text = reader["Address"].ToString();
                            }
                        }
                    }
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string userId = Session["UserID"].ToString();
            if (!string.IsNullOrEmpty(userId))
            {
                string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    string query = "UPDATE user_master SET Name=@Name, Contact_no=@Phone, Address=@Address " +
                                   "WHERE User_id=@User_id";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@User_id", userId);
                        cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());

                        int rowsAffected = cmd.ExecuteNonQuery();
                        if (rowsAffected > 0)
                        {
                            lblMessage.Text = "Profile updated successfully!";
                            lblError.Text = string.Empty;
                        }
                        else
                        {
                            lblError.Text = "Error updating profile.";
                            lblMessage.Text = string.Empty;
                        }
                    }
                }
            }
        }
    }
   
