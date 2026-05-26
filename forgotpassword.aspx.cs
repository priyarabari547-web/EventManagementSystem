using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class forgotpassword : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string newPassword = txtNewPassword.Text.Trim();
        string confirmPassword = txtConfirmPassword.Text.Trim();

        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string checkUserQuery = "SELECT COUNT(*) FROM user_master WHERE Email_id = @Email AND IsActive = 1";

            SqlCommand checkCmd = new SqlCommand(checkUserQuery, conn);
            checkCmd.Parameters.AddWithValue("@Email", email);

            conn.Open();
            int userExists = (int)checkCmd.ExecuteScalar();

            if (userExists == 1)
            {
                string updateQuery = "UPDATE user_master SET password = @NewPassword WHERE Email_id = @Email";

                SqlCommand updateCmd = new SqlCommand(updateQuery, conn);
                updateCmd.Parameters.AddWithValue("@NewPassword", newPassword);
                updateCmd.Parameters.AddWithValue("@Email", email);

                int rowsAffected = updateCmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblSuccessMessage.Text = "Your password has been reset successfully.";
                    lblSuccessMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "";
                }
                else
                {
                    lblMessage.Text = "Error updating password. Please try again.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblMessage.Text = "Email not found or account is inactive.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
            conn.Close();
        }
    }
}