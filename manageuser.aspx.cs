using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class manageuser : System.Web.UI.Page
{


    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadUsers();
        }
    }
    private void LoadUsers()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT User_id, Email_id, contact_no, city, Reg_date, IsActive FROM user_master", con);
        DataTable dt = new DataTable();
        da.Fill(dt);
        gvUsers.DataSource = dt;
        gvUsers.DataBind();
    }
   
    protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvUsers.EditIndex = e.NewEditIndex;
        LoadUsers();
    }

    protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
        TextBox txtPhone = (TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtPhone");
        TextBox txtCity = (TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtCity");

        con.Open();
        SqlCommand cmd = new SqlCommand("UPDATE user_master SET contact_no = @Phone, city = @City WHERE User_id = @UserId", con);
        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
        cmd.Parameters.AddWithValue("@City", txtCity.Text);
        cmd.Parameters.AddWithValue("@UserId", userId);
        cmd.ExecuteNonQuery();
        con.Close();

        gvUsers.EditIndex = -1;
        LoadUsers();
    }

    protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvUsers.EditIndex = -1;
        LoadUsers();
    }

    protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
        con.Open();
        SqlCommand cmd = new SqlCommand("DELETE FROM user_master WHERE User_id = @UserId", con);
        cmd.Parameters.AddWithValue("@UserId", userId);
        cmd.ExecuteNonQuery();
        con.Close();

        LoadUsers();
    }

    protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvUsers.PageIndex = e.NewPageIndex;
        LoadUsers();
    }
    protected void chkIsActive_CheckedChanged(object sender, EventArgs e)
    {
        CheckBox chk = (CheckBox)sender;
        GridViewRow row = (GridViewRow)chk.NamingContainer;
        int userId = Convert.ToInt32(gvUsers.DataKeys[row.RowIndex].Value);
        bool isActive = chk.Checked;

        string query = "UPDATE user_master SET IsActive = @IsActive WHERE User_id = @User_id";

        SqlCommand cmd = new SqlCommand(query, con);

        cmd.Parameters.AddWithValue("@IsActive", isActive);
        cmd.Parameters.AddWithValue("@User_id", userId);
        con.Open();
        cmd.ExecuteNonQuery();


    }
}