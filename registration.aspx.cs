using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class registration : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnRegister_Click(object sender, EventArgs e)
    {
        string name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();
        string address = txtAddress.Text.Trim();
        string city = txtCity.Text.Trim();
        string state = txtState.Text.Trim();
        string contact = txtContact.Text.Trim();
       // string hashedPassword = BCrypt.Net.BCrypt.HashPassword(password); // Hashing password
        DateTime regDate = DateTime.Now;

        string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {

            string checkQuery = "SELECT COUNT(*) FROM user_master WHERE Email_id = @Email";
            SqlCommand cmd1 = new SqlCommand(checkQuery, conn);
            cmd1.Parameters.AddWithValue("@Email", email);
            conn.Open();
            int userExists = (int)cmd1.ExecuteScalar();
            conn.Close();

            if (userExists > 0)
            {
                
                Response.Write("<script>alert('You have already registered please Login!'); window.location.href='userlogin.aspx';</script>");
                return;
            }

            string query = "INSERT INTO user_master (name, Email_id, password, address, city, state, contact_no, Reg_date) " +
                           "VALUES (@name, @Email, @Password, @Address, @City, @State, @Contact, @RegDate)";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@City", city);
                cmd.Parameters.AddWithValue("@State", state);
                cmd.Parameters.AddWithValue("@Contact", contact);
                cmd.Parameters.AddWithValue("@RegDate", regDate);

             
                
                
                conn.Open();
                int rowsAffected = cmd.ExecuteNonQuery();
                conn.Close();

                if (rowsAffected > 0)
                {
                    Response.Write("<script>alert('Registration successful!'); window.location.href='userlogin.aspx';</script>");
                }
                else
                {
                    Response.Write("<script>alert('Registration failed. Please try again.');</script>");
                }
            }
        }



//end
    }
}

