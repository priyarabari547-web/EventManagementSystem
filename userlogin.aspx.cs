using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class login : System.Web.UI.Page
{
     protected void Page_Load(object sender, EventArgs e)
    {
        // Clear previous sessions
        Session["UserID"] = null;
        Session["AdminID"] = null;
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();
        string role = ddlRole.SelectedValue; // Get selected role

        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        string tableName = (role == "admin") ? "admin_master" : "user_master";
        string idField = (role == "admin") ? "admin_id" : "User_id";

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT " + idField + ", name FROM " + tableName + " WHERE Email_id = @Email AND password = @Password";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Password", password);

            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            if (reader.Read()) // If user is found
            {
                string userId = reader[idField].ToString();
                string userName = reader["name"].ToString();

                if (role == "admin")
                {
                    Session["AdminID"] = userId;
                    Session["AdminName"] = userName;
                    Response.Redirect("admin.aspx"); // Redirect to admin panel
                }
                else
                {

                    Session["UserID"] = userId;
                    Session["UserName"] = userName;
                    Response.Redirect("start.aspx"); // Redirect to user dashboard

                }
            }
            else
            {
                if (role == "admin")
                {
                    Response.Write("<script>alert('Invalid Email or Password!');</script>");
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                            "alert('Invalid email or password! Please register first.'); window.location.href='registration.aspx';", true);
                }
            }
        }
    }
}